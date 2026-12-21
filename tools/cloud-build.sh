#!/usr/bin/env bash
set -euo pipefail
umask 077
# Only run on a disposable GitHub runner with a newly provisioned volume.
[[ ${GITHUB_ACTIONS:-} == true && ! -e .env ]]
: "${SEED_SHA256:?Missing approved configuration digest}"
echo "$SEED_SHA256  seed.sql.gz" | sha256sum -c -
sed -E 's/^(MYSQL_PASSWORD|MYSQL_ROOT_PASSWORD|ADMIN_PASSWD)=.*/\1='$(openssl rand -hex 24)'/; s/^PS_DEV_MODE=.*/PS_DEV_MODE=0/' .env.example > .env
export COMPOSE_PROJECT_NAME="build-$GITHUB_RUN_ID-$GITHUB_RUN_ATTEMPT"
export MYSQL_VOLUME_NAME="$COMPOSE_PROJECT_NAME-data"
if docker volume inspect "$MYSQL_VOLUME_NAME" >/dev/null 2>&1; then exit 1; fi
docker compose up -d --wait mysql prestashop
ready() {
  for i in {1..120}; do
    if curl -fsS --max-time 4 http://localhost:8092/ 2>/dev/null | grep -i '</html>' >/dev/null; then return; fi
    sleep 3
  done
  return 1
}
ready
docker compose stop prestashop
gzip -dc seed.sql.gz | docker compose exec -T mysql sh -c 'MYSQL_PWD="$MYSQL_PASSWORD" mysql --default-character-set=utf8mb4 -u "$MYSQL_USER" "$MYSQL_DATABASE"'
docker compose start prestashop
ready
docker compose exec -T prestashop php -r '$_SERVER["HTTP_HOST"]="localhost:8092"; require "config/config.inc.php"; Tools::clearSmartyCache();'
export CAN_DIVERSIO_DIST="$PWD/dist"
python3 tools/export-site.py
python3 tools/postprocess-site.py "$CAN_DIVERSIO_DIST"
python3 tools/publish-production.py --check
