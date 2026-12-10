#!/usr/bin/env bash
set -euo pipefail

app_dir=/workspace/frappe_peppol
site=peppol.localhost
cd /home/frappe/frappe-bench

# Serialize bootstrap runs that use the same site volume.
exec 9>sites/.peppol-bootstrap.lock
flock 9

if [[ ! -L apps/frappe_peppol ]]; then
    bench get-app --soft-link --skip-assets "$app_dir"
fi

bench set-config -g redis_cache redis://redis:6379/0
bench set-config -g redis_queue redis://redis:6379/1
bench set-config -g redis_socketio redis://redis:6379/1

if [[ ! -d "sites/$site" ]]; then
    bench new-site "$site" --db-host db --db-root-username root \
        --db-root-password "${DB_ROOT_PASSWORD:?}" \
        --mariadb-user-host-login-scope '%' \
        --admin-password "${SITE_ADMIN_PASSWORD:?}"
fi

bench --site "$site" install-app erpnext frappe_peppol
bench --site "$site" list-apps --format json | env/bin/python -c '
import json
import sys

site = sys.argv[1]
apps = set(json.load(sys.stdin)[site])
missing = {"frappe", "erpnext", "frappe_peppol"} - apps
if missing:
    sys.exit("Missing installed apps: " + ", ".join(sorted(missing)))
print(f"{site}: " + ", ".join(sorted(apps)))
' "$site"
