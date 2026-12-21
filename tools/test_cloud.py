import json
import os
import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch as environment

import cloud
import mobile


class Server:
    def __init__(self, base):
        self.base = base

    def path(self, path):
        return self.base / path.lstrip("/")

    def open(self, path, mode):
        return self.path(path).open("xb" if mode == "wx" else mode)

    def lstat(self, path):
        return self.path(path).lstat()

    def mkdir(self, path, mode):
        self.path(path).mkdir(mode=mode)

    def chmod(self, path, mode):
        self.path(path).chmod(mode)

    def posix_rename(self, src, dest):
        self.path(src).replace(self.path(dest))


class TestMobile(unittest.TestCase):
    def setUp(self):
        tmp = tempfile.TemporaryDirectory()
        self.addCleanup(tmp.cleanup)
        self.server = Server(Path(tmp.name))
        self.server.path("/deploy-backups").mkdir()
        self.files = {name: b"content" for name in cloud.ROOT_FILES}
        self.files["robots.txt"] = b"Sitemap: https://candiversio.cat/sitemap.xml"
        self.files["sitemap.xml"] = ("<urlset>" + "".join(
            f"<url><loc>{cloud.BASE}{route}</loc></url>" for route in cloud.ROUTES) + "</urlset>").encode()
        for name, route in cloud.PAGES.items():
            self.files[name] = (f'<link rel="canonical" href="{cloud.BASE}{route}">'
                                '<script type="application/ld+json">{"a":1}</script>'
                                '<h1>Can Diversió</h1><p>Original</p>').encode()
        for name, data in self.files.items():
            path = self.server.path("/web/" + name)
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_bytes(data)
        self.op = dict(file="index.html", before="Original", after="Revisat")
        self.new = mobile.patch(self.files, [self.op])

    def test_preview_and_publish(self):
        summary = self.server.path("/summary")
        with environment.dict(os.environ, GITHUB_SHA="test", TARGET="production", GITHUB_STEP_SUMMARY=str(summary)), \
                environment.object(Path, "read_text", return_value=json.dumps([self.op])), \
                environment.object(mobile, "deploy") as mock:
            mobile.mobile(self.server, "1", "")
            mock.assert_not_called()
            code = summary.read_bytes().decode().split()[-1]
            with self.assertRaises(RuntimeError):
                mobile.mobile(self.server, "2", "wrong")
            mock.assert_not_called()
            mobile.mobile(self.server, "3", code)
            mock.assert_called_once()

    def test_success(self):
        cloud.deploy(self.server, self.new, "run", lambda f: None, self.files)
        self.assertEqual(cloud.read(self.server, "/web/index.html"), self.new["index.html"])
        self.assertTrue(list(self.server.path("/deploy-backups/run").glob("*.old")))

    def test_restore(self):
        def fail(files):
            raise ValueError()
        with self.assertRaises(ValueError):
            cloud.deploy(self.server, self.new, "run", fail, self.files)
        self.assertEqual(cloud.read(self.server, "/web/index.html"), self.files["index.html"])

    def test_conflict(self):
        self.server.path("/web/index.html").write_bytes(b"edited")
        with self.assertRaises(RuntimeError):
            cloud.deploy(self.server, self.new, "run", lambda f: None, self.files)
        self.assertEqual(cloud.read(self.server, "/web/index.html"), b"edited")

    def test_invalid_export(self):
        with self.assertRaises(RuntimeError):
            cloud.validate_files(dict(self.files, **{"index.html": b"localhost"}))

    def test_ambiguous(self):
        with self.assertRaises(RuntimeError):
            mobile.patch({"index.html": b"Original Original"}, [self.op])

    def test_invalid_target(self):
        with self.assertRaises(RuntimeError):
            mobile.patch(self.files, [dict(self.op, file="../private")])

    def test_interrupted_upload(self):
        new = dict(self.new, **{"robots.txt": self.files["robots.txt"] + b"\n"})
        rename = self.server.posix_rename

        def interrupt(src, dest):
            if dest == "/web/index.html" and src.endswith(".new"):
                raise OSError("Interrupted")
            rename(src, dest)

        self.server.posix_rename = interrupt
        with self.assertRaises(OSError):
            cloud.deploy(self.server, new, "run", lambda f: None, self.files)
        self.assertEqual(cloud.read(self.server, "/web/robots.txt"), self.files["robots.txt"])

    def test_missing_staging(self):
        with environment.dict(os.environ, TARGET="proves", STAGING_URL=""):
            with self.assertRaises(RuntimeError):
                mobile.mobile(self.server, "1", "")
