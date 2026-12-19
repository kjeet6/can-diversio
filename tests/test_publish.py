"""Offline transport checks. Never contact the host or read the keychain."""

import ftplib
import runpy
import ssl
import tempfile
import unittest
from pathlib import Path
from unittest.mock import call, patch


@patch("builtins.print", new=lambda *args, **kwargs: None)
class PublishTransportTests(unittest.TestCase):
    def setUp(self):
        directory = tempfile.TemporaryDirectory()
        self.addCleanup(directory.cleanup)
        root = Path(directory.name)
        self.page = root / "index.html"
        self.page.write_bytes(b"test")
        script = Path(__file__).resolve().parents[1] / "tools" / "publish-production.py"
        with patch.dict("os.environ", CAN_DIVERSIO_DIST=str(root)):
            self.publish = runpy.run_path(str(script))

        plain = patch("ftplib.FTP", side_effect=AssertionError("Plain FTP"))
        plain.start()
        self.addCleanup(plain.stop)
        tls = patch("ftplib.FTP_TLS", autospec=True)
        self.client = tls.start()
        self.addCleanup(tls.stop)
        self.ftp = self.client.return_value.__enter__.return_value

    def test_verified_tls_and_private_data_before_upload(self):
        self.publish["upload"]([self.page], "dummy")
        context = self.client.call_args.kwargs["context"]
        self.assertTrue(context.check_hostname)
        self.assertEqual(context.verify_mode, ssl.CERT_REQUIRED)
        self.assertEqual(self.ftp.method_calls[:4], [
            call.connect(self.publish["FTP_HOST"], 21),
            call.login(self.publish["FTP_USER"], "dummy"),
            call.prot_p(),
            call.cwd("/web"),
        ])
        self.assertEqual(self.ftp.storbinary.call_args.args[0], "STOR /web/index.html")

    def test_certificate_failure_stops_upload(self):
        self.ftp.login.side_effect = ssl.SSLCertVerificationError()
        with self.assertRaises(ssl.SSLCertVerificationError):
            self.publish["upload"]([self.page], "dummy")
        self.ftp.cwd.assert_not_called()
        self.ftp.storbinary.assert_not_called()

    def test_unprotected_data_channel_stops_upload(self):
        self.ftp.prot_p.side_effect = ftplib.error_perm("Protection denied")
        with self.assertRaises(ftplib.error_perm):
            self.publish["upload"]([self.page], "dummy")
        self.ftp.cwd.assert_not_called()
        self.ftp.storbinary.assert_not_called()
