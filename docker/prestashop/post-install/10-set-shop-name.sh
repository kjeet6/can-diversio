#!/bin/sh
set -eu

mysql \
  --default-character-set=utf8mb4 \
  --host="${DB_SERVER}" \
  --port="${DB_PORT:-3306}" \
  --user="${DB_USER}" \
  --password="${DB_PASSWD}" \
  "${DB_NAME}" \
  --execute="
    UPDATE ${DB_PREFIX}configuration
    SET value = '${SHOP_NAME}'
    WHERE name = 'PS_SHOP_NAME';

    UPDATE ${DB_PREFIX}shop
    SET name = '${SHOP_NAME}';
  "
