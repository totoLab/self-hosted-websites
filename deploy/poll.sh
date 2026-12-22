#!/bin/sh
# Started by the nginx entrypoint: check for new commits every 5 minutes.
# Runs as the nginx user so npm install scripts don't get root.
su nginx -s /bin/sh -c 'while :; do
  update-sites || echo "update-sites: FAILED, still serving the previous version"
  sleep 300
done' &
