FROM nginx:alpine
# nginx serves /var/www, which points at the current release
RUN apk add --no-cache git nodejs npm \
 && mkdir /srv/sites && chown nginx: /srv/sites \
 && rm -rf /var/www && ln -s /srv/sites/www /var/www
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY --chmod=755 update-sites.sh /usr/local/bin/update-sites
COPY --chmod=755 poll.sh /docker-entrypoint.d/99-poll.sh
