# FrankenPHP with PHP 8.4; no PHP development server or s6 required.
FROM dunglas/frankenphp:1-php8.4-bookworm

# The Home Assistant addon_config volume is mounted at /config.
# Keep Caddy's own state outside that mount.
ENV XDG_CONFIG_HOME=/tmp/caddy-config \
    XDG_DATA_HOME=/tmp/caddy-data

RUN apt-get update && apt-get install -y --no-install-recommends \
      curl ca-certificates tar gosu && \
    rm -rf /var/lib/apt/lists/* && \
    install-php-extensions sqlite3 pdo_sqlite

WORKDIR /var/www/html

# Pin the official GitHub mirror to a specific version tag.
# Update this commit deliberately when upgrading oPodSync.
ARG OPODSYNC_VERSION="0.6.0"
ARG OPODSYNC_URL="https://codeload.github.com/kd2org/opodsync/tar.gz/refs/tags/${OPODSYNC_VERSION}"
ARG OPODSYNC_SHA256="646b9a78cbddd973dd172644992b09ac3691656541ae440075c86ac53cb84b4d"

RUN set -eux; \
    curl -fsSL "$OPODSYNC_URL" -o /tmp/opodsync.tar.gz; \
    if [ -n "$OPODSYNC_SHA256" ]; then \
      echo "$OPODSYNC_SHA256  /tmp/opodsync.tar.gz" | sha256sum -c -; \
    fi; \
    mkdir -p /tmp/opod; \
    tar -xzf /tmp/opodsync.tar.gz -C /tmp/opod; \
    SRVDIR="$(find /tmp/opod -type d -name server -print -quit)"; \
    test -n "$SRVDIR"; \
    cp -a "$SRVDIR"/. /var/www/html/; \
    rm -rf /tmp/opod /tmp/opodsync.tar.gz; \
    mkdir -p /config/opodsync; \
    rm -rf /var/www/html/data; \
    ln -s /config/opodsync /var/www/html/data

RUN cp "$PHP_INI_DIR/php.ini-production" "$PHP_INI_DIR/php.ini" && \
    { \
      echo 'expose_php=Off'; \
      echo 'display_errors=Off'; \
      echo 'log_errors=On'; \
      echo 'memory_limit=128M'; \
      echo 'post_max_size=16M'; \
      echo 'upload_max_filesize=16M'; \
      echo 'file_uploads=On'; \
      echo 'allow_url_fopen=Off'; \
      echo 'open_basedir=/var/www/html:/tmp:/config'; \
      echo 'disable_functions=exec,passthru,shell_exec,system,proc_open,popen'; \
      echo 'session.save_path=/config/opodsync/sessions'; \
    } > "$PHP_INI_DIR/conf.d/50-hardening.ini"

COPY Caddyfile /etc/frankenphp/Caddyfile
COPY start.sh /usr/local/bin/opodsync-start
RUN chmod 0755 /usr/local/bin/opodsync-start && \
    chown -R www-data:www-data /var/www/html && \
    mkdir -p /tmp/caddy-config /tmp/caddy-data && \
    chown -R www-data:www-data /tmp/caddy-config /tmp/caddy-data

HEALTHCHECK --interval=30s --timeout=5s --start-period=10s --retries=3 \
    CMD curl -fsS http://127.0.0.1:8080/ >/dev/null || exit 1

EXPOSE 8080
CMD ["/usr/local/bin/opodsync-start"]
