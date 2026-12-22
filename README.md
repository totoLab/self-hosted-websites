# self-hosted-websites
Code of static self hosted websites I made.

## Deploy
`docker compose up -d --build` starts nginx on port 2002. It checks `main` every 5 minutes, builds the sites and switches to the new version; if a build fails, the old one stays online.

- Deploy now: `docker exec -u nginx nginx-site update-sites`
- Changed `deploy/` or `docker-compose.yml`: `git pull && docker compose up -d --build`
- New site: add a folder named like its subdomain, with a `package.json` that builds to `dist/`, or just an `html/` folder
- Not in git: `www/public/{data,icons}.json` and `proiezione/SongBooks/`
