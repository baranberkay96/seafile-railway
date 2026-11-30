# Seafile start (Railway). Runs before the image's own my_init.
# The first admin always gets a usable password; no deploy-form value stops the deploy.
log() { echo "[seafile-start] $*"; }
rnd() { head -c 48 /dev/urandom | base64 | tr -dc A-Za-z0-9 | head -c 40; }
E="${INIT_SEAFILE_ADMIN_EMAIL:-}"
case "$E" in
*[!A-Za-z0-9._@+-]* | "") log "WARNING: INIT_SEAFILE_ADMIN_EMAIL is empty or invalid, using admin@example.com"; export INIT_SEAFILE_ADMIN_EMAIL=admin@example.com ;;
?*@?*.?*) ;;
*) log "WARNING: INIT_SEAFILE_ADMIN_EMAIL is not an email address, using admin@example.com"; export INIT_SEAFILE_ADMIN_EMAIL=admin@example.com ;;
esac
P="${INIT_SEAFILE_ADMIN_PASSWORD:-}"
if [ ${#P} -lt 12 ] || [ ${#P} -gt 128 ]; then
log "WARNING: INIT_SEAFILE_ADMIN_PASSWORD must be 12-128 characters (got ${#P})."
log "On a new install the admin gets a random password nobody knows (login LOCKED; the image default asecret is never used)."
log "Fix: set it before the first start, or later reset it: railway ssh, then /opt/seafile/seafile-server-latest/reset-admin.sh."
export INIT_SEAFILE_ADMIN_PASSWORD="$(rnd)"
fi
unset P E
J="${JWT_PRIVATE_KEY:-}"
if [ ${#J} -lt 32 ]; then
log "WARNING: JWT_PRIVATE_KEY is shorter than 32 characters; using a random one."
export JWT_PRIVATE_KEY="$(rnd)$(rnd)"
fi
unset J
if [ -z "${SEAFILE_SERVER_HOSTNAME:-}" ] && [ -n "${RAILWAY_PUBLIC_DOMAIN:-}" ]; then
export SEAFILE_SERVER_HOSTNAME="$RAILWAY_PUBLIC_DOMAIN"
fi
rm -rf /shared/lost+found
log "admin $INIT_SEAFILE_ADMIN_EMAIL; server ${SEAFILE_SERVER_PROTOCOL:-http}://${SEAFILE_SERVER_HOSTNAME:-unset}"
exec /sbin/my_init -- /scripts/enterpoint.sh
