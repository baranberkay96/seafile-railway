# NOTICE: Seafile template

## Software deployed

| Component | Licence | Source |
|---|---|---|
| Seafile Server CE 13.0.30 (seafile-server, Seahub, Go file server) | AGPL-3.0 (server) / Apache-2.0 (Seahub) (© Seafile Ltd. and contributors) | official image `seafileltd/seafile-mc:13.0.30`, used unmodified |
| MariaDB 10.11.20 | GPL-2.0 | official `mariadb` image |
| Redis 8.2 | RSALv2/SSPLv1/AGPLv3 | official `redis` image |

## Written for this template

`services/seafile/seafile-start.sh`, `services/to-template.py` (adapted from our own Mongo Express template), `template.json`, `README.md`, `TEMPLATE.md`, this file. MIT, © 2026 the template author. Nothing is built; the start command validates variables and runs the image's own `/sbin/my_init -- /scripts/enterpoint.sh`.

## Upstream sources checked (2026-11-30, read only; nothing was executed locally)

- `haiwen/seafile-admin-docs`: `manual/repo/docker/ce/seafile-server.yml` and `ce/env` (service set, variables).
- `haiwen/seafile-docker`: `image/seafile_13.0/Dockerfile` (CMD), `scripts/scripts_13.0/start.py` (admin from `INIT_SEAFILE_ADMIN_*`, default `asecret`).
- Docker Hub digests of all images.

## Market templates reviewed

`seafile`, `seafile-onlyoffice` (Railway marketplace): topology and variables only. Nothing was copied.

## Names and affiliation

Seafile is a trademark of Seafile Ltd. Community template, not affiliated with or endorsed by Seafile Ltd. Icons from homarr-labs/dashboard-icons (Apache-2.0).
