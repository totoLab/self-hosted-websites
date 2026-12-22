#!/bin/sh
# Pull main, build every site, then switch to the new version in one step.
# Any failure stops here and leaves the current version online.
set -eu
export HOME=/srv/sites NG_CLI_ANALYTICS=false ASTRO_TELEMETRY_DISABLED=1
cd /srv/sites
exec 9>lock
flock 9

[ -d repo/.git ] || git clone -q --depth 1 https://github.com/totoLab/self-hosted-websites.git repo
git -C repo fetch -q --depth 1 origin main
sha=$(git -C repo rev-parse FETCH_HEAD)
[ "$(readlink www || true)" != "releases/$sha" ] || exit 0

echo "update-sites: building $sha"
git -C repo reset -q --hard "$sha"
new=releases/$sha
rm -rf "$new"
mkdir -p "$new"

# Every top-level folder is a site, published as www/<folder>:
#   package.json -> npm run build, serve dist/
#   otherwise    -> serve html/
for d in repo/*/; do
  site=$(basename "$d")
  if [ -f "$d/package.json" ]; then
    (cd "$d" && npm ci --no-audit --no-fund && npm run build)
    cp -r "$d/dist" "$new/$site"
  elif [ -d "$d/html" ]; then
    cp -r "$d/html" "$new/$site"
  fi
done

ln -sfn "$new" www.new
mv -T www.new www
find releases -mindepth 1 -maxdepth 1 ! -name "$sha" -exec rm -rf {} +
echo "update-sites: $sha is live"
