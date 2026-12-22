FROM node:24-alpine AS node

FROM nginx:alpine
# Alpine's nodejs package trails behind: take Node from the official image
COPY --from=node /usr/local/bin/node /usr/local/bin/
COPY --from=node /usr/local/lib/node_modules/npm /usr/local/lib/node_modules/npm
# nginx serves /var/www, which points at the current release
RUN apk add --no-cache git libstdc++ \
 && ln -s ../lib/node_modules/npm/bin/npm-cli.js /usr/local/bin/npm \
 && mkdir /srv/sites && chown nginx: /srv/sites \
 && rm -rf /var/www && ln -s /srv/sites/www /var/www
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY --chmod=755 update-sites.sh /usr/local/bin/update-sites
COPY --chmod=755 poll.sh /docker-entrypoint.d/99-poll.sh
