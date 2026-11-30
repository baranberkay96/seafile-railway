# Seafile 13.0 File Sync & Share: Railway template spec

## Listing

| Field | Value |
|---|---|
| Name | **Seafile 13.0 File Sync & Share** |
| Description | Self-hosted file sync and sharing with desktop and mobile clients. (66 chars) |
| Category | Storage |
| Icon | `https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/svg/seafile.svg` |
| Repo | `baranberkay96/seafile-railway` (start command source; official images) |

## Base market templates (checked 2026-11-30)

| Code | Deploys | Stack | Problems |
|---|---|---|---|
| `seafile-onlyoffice` | 29 | third-party repo builds | unpinned third-party code |
| `seafile` | 3 | `13.0-latest`, mariadb 10.11, redis, seadoc, notification, proxy repo | floating tags, hardcoded DB host, 6 services incl. third-party proxy |

## Improvements over market templates

1. Admin password validated: empty/short values never fall back to the image default `asecret` (random lock + log, STANDARD 8.29/8.40).
2. Official CE compose stack (Seafile, MariaDB 10.11, Redis), all pinned by digest; private references instead of hardcoded hosts.
3. Volumes for `/shared`, MariaDB and Redis; MariaDB on `::`, buffer pool 256 MB.
4. SeaDoc/notification server left off (optional upstream add-ons) to avoid a path-routing proxy.

## Pinned versions

| Service | Source | Version |
|---|---|---|
| Seafile | `seafileltd/seafile-mc:13.0.30@sha256:92df4680…fc2f` | CE 13.0.30 (2026-11-21) |
| MariaDB | `mariadb:10.11.20@sha256:aed943ea…1738` | 10.11.20 |
| Redis | `redis:8.2.11@sha256:b0b01167…c8d` | Railway base |

Seafile 14.0.11 exists, but the official CE compose docs still point to 13.0; upgrade once the docs move.

## Resource estimate

Measured on the test deploy (2026-11-30): Seafile 0.49 GB, MariaDB 0.16 GB, Redis 0.03 GB; CPU ~0 idle. Estimated ≈ $7/month RAM + volumes. Minimum plan: Trial for testing, Hobby recommended.

## Verification checklist

- [x] All 3 services SUCCESS; `/accounts/login/` healthcheck 200.
- [x] API token: wrong password 400, generated admin 200; created a library, uploaded a file through the file server, listed it.
- [x] Web login form over HTTPS: 302 after sign-in (no CSRF error behind Railway's proxy).
- [x] `INIT_SEAFILE_ADMIN_PASSWORD=abc` (8.29): redeploy SUCCESS, warning logged, existing install kept.
- [ ] Post-publish deploy: not run (publishing blocked by the workspace live-template limit).

## Open questions

- The first test project never got deployments during a 429 lockout of the shared API token; the re-run passed.
- Email (invites, password reset) needs SMTP settings (Pro only on Railway).
