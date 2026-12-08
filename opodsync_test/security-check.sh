#!/bin/sh
# Read-only checks. Set BASE_URL to the test instance (without trailing slash).
set -eu
BASE_URL="${1:?Usage: security-check.sh http://host:port}"
BASE_URL="${BASE_URL%/}"
fail=0
for path in \
    /data/data.sqlite \
    /data/config.local.php \
    /data/sessions/ \
    /data/cache/ \
    /inc/DB.php \
    /.htaccess \
    /index.php.bak; do
    status="$(curl -sS --max-time 10 -o /dev/null -w '%{http_code}' "$BASE_URL$path")" || status=ERROR
    case "$status" in
        403|404) printf 'PASS %-30s HTTP %s\n' "$path" "$status" ;;
        *) printf 'FAIL %-30s HTTP %s\n' "$path" "$status"; fail=1 ;;
    esac
done
exit "$fail"
