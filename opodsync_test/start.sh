#!/bin/sh
set -eu

# The Home Assistant Supervisor mounts addon_config at /config.
mkdir -p /config/opodsync/sessions /config/opodsync/cache
if [ ! -f /config/opodsync/config.local.php ]; then
    cat > /config/opodsync/config.local.php <<'PHP'
<?php
namespace OPodSync;
const BASE_URL = 'http://127.0.0.1:8080/';
const DATA_ROOT = __DIR__;
const CACHE_ROOT = DATA_ROOT . '/cache';
const DB_FILE = DATA_ROOT . '/data.sqlite';
PHP
fi
chown -R www-data:www-data /config/opodsync
exec gosu www-data frankenphp run --config /etc/frankenphp/Caddyfile
