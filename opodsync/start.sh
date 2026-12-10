#!/bin/sh
set -eu

# The Home Assistant Supervisor mounts addon_config at /config.
mkdir -p /config/opodsync/sessions /config/opodsync/cache

ENABLE_SUBSCRIPTIONS_VALUE=false

# Home Assistant stores addon options in /data/options.json.
# Do not rely on environment variables in a custom FrankenPHP image.
if [ -f /data/options.json ] && grep -q '"enable_subscriptions"[[:space:]]*:[[:space:]]*true' /data/options.json; then
    ENABLE_SUBSCRIPTIONS_VALUE=true
fi

echo "[opodsync] starting"
echo "[opodsync] data dir: /config/opodsync"
echo "[opodsync] subscriptions enabled: ${ENABLE_SUBSCRIPTIONS_VALUE}"
echo "[opodsync] generating config.local.php"

cat > /config/opodsync/config.local.php <<PHP
<?php
namespace OPodSync;
const BASE_URL = 'http://127.0.0.1:8080/';
const DATA_ROOT = __DIR__;
const CACHE_ROOT = DATA_ROOT . '/cache';
const DB_FILE = DATA_ROOT . '/data.sqlite';
const ENABLE_SUBSCRIPTIONS = ${ENABLE_SUBSCRIPTIONS_VALUE};
PHP
chown -R www-data:www-data /config/opodsync
exec gosu www-data frankenphp run --config /etc/frankenphp/Caddyfile
