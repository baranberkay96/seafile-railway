# Deploy and Host Seafile with Railway

Seafile is an open-source file sync and share platform known for speed and reliability: desktop sync clients, mobile apps, web access, shared libraries and links. This template runs Seafile Community Edition 13.0 on Railway with MariaDB, Redis, a persistent volume and the first admin created from a generated password.

## About Hosting Seafile

Seafile stores files in "libraries" with block-level deduplication and version history, and syncs them with its own desktop and mobile clients. The official container bundles the Seafile server, the Go file server, the Seahub web app and nginx; it needs MariaDB/MySQL and a cache. This template follows the official CE compose setup (Seafile, MariaDB 10.11, Redis) on Railway's private network. The Seafile volume at `/shared` holds file blocks, configuration and logs. The admin is created on first start from deploy variables; the image's well-known default password is never used.

## Common Use Cases

- A self-hosted Dropbox/OneDrive replacement with desktop sync for Windows, macOS and Linux
- Team file sharing with group libraries, permissions and share links
- Mobile photo upload and access to documents on the go
- Versioned storage with file history and trash for small businesses

## Dependencies for Seafile Hosting

- Seafile CE 13.0 (`seafileltd/seafile-mc`)
- MariaDB 10.11 (three databases: ccnet, seafile, seahub)
- Redis 8.2 (cache)

### Deployment Dependencies

- Seafile admin manual: https://manual.seafile.com
- Docker CE setup reference: https://manual.seafile.com/latest/setup/setup_ce_by_docker/
- Seafile clients: https://www.seafile.com/en/download/
- Source code: https://github.com/haiwen/seafile-server

### Implementation Details

| Service | Image | Role |
|---|---|---|
| Seafile | `seafileltd/seafile-mc:13.0.30` | Web app, file server, nginx; volume `/shared` |
| MariaDB | `mariadb:10.11.20` | Databases; volume `/var/lib/mysql` |
| Redis | `redis:8.2` | Cache; volume |

**First sign-in.** Open the public domain and sign in with `INIT_SEAFILE_ADMIN_EMAIL` (default `admin@example.com`) and the password from `INIT_SEAFILE_ADMIN_PASSWORD` on the Seafile service. Change the email and password in Settings. Then install a Seafile client and add the account with `https://{your-domain}`.

**Passwords.** The admin variables are used only on the first start. An empty or shorter-than-12-character password never falls back to Seafile's default: a random one is used and the deploy log explains how to reset it (`reset-admin.sh` via `railway ssh`).

**Custom domain.** The server URL is written into Seafile's configuration on the first start. After adding a custom domain, update `SERVICE_URL` and `FILE_SERVER_ROOT` in System Admin, Settings.

**Not included.** SeaDoc (online document editor), the notification server, OnlyOffice/Collabora and Seafile AI are optional upstream add-ons and are switched off. Email (invitations, password reset) needs SMTP settings in `seahub_settings.py`; Railway allows outbound SMTP on Pro only.

**Resources.** Idle: Seafile ~300-400 MB, MariaDB ~150-250 MB, Redis ~10 MB. Trial works for testing; Hobby is recommended. Files count against the `/shared` volume.

**Scaling.** One Seafile replica (the volume holds the file blocks).

**Upgrading.** Images are pinned by digest. To upgrade within 13.0, change the Seafile image to a newer `13.0.x` tag and redeploy. For major upgrades follow the upgrade notes in the Seafile manual.

### Why Deploy Seafile on Railway?

Railway runs Seafile with its database and cache, HTTPS and persistent storage from one click, so you get a private sync-and-share server for your team in minutes. This is a community template, not affiliated with Seafile Ltd.
