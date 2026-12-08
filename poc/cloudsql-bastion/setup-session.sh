#!/usr/bin/env bash
set -euo pipefail

# Interactive shell alias generator for Cloud SQL bastion workflow
# Usage: ./setup-session.sh

BASTION_VM="${1:-${BASTION_VM:-sql-bastion-2026-11-19--234730}}"
CLOUD_SQL_INSTANCE="${2:-${CLOUD_SQL_INSTANCE:-a083gt-test:northamerica-northeast1:businesses-db-test}}"
DATABASE="${3:-${DATABASE:-business}}"
GCP_PROJECT="${GCP_PROJECT:-c4hnrd-test}"
GCP_ZONE="${GCP_ZONE:-northamerica-northeast1-a}"
LOCAL_PORT="${4:-${LOCAL_PORT:-5435}}"

cat << 'EOF'

╔═══════════════════════════════════════════════════════════════════════════╗
║                     Cloud SQL Bastion Workflow                            ║
║                                                                           ║
║  Recommended: Use systemd service (auto-cleanup on disconnect)            ║
║  Open 2 terminal windows and run these commands:                          ║
║  Then connect via any tool (psql, VS Code, DBeaver, etc.)                 ║
╚═══════════════════════════════════════════════════════════════════════════╝

EOF

echo "TERMINAL 1: SSH to bastion + authenticate"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo -e "\033[32m gcloud compute ssh $BASTION_VM \\\\\033[0m"
echo -e "\033[32m  --tunnel-through-iap \\\\\033[0m"
echo -e "\033[32m  --zone=$GCP_ZONE \\\\\033[0m"
echo -e "\033[32m  --project=$GCP_PROJECT \\\\\033[0m"
echo -e "\033[32m  --ssh-flag='-o ControlMaster=no'\033[0m"
echo ""
echo "# Then on bastion, authenticate:"
echo -e "\033[32m gcloud auth application-default login --no-launch-browser\033[0m"
echo "  ↳ You will see: \"Do you want to continue (Y/n)?\" — type Y"
echo "  ↳ Then: \"Go to the following link in your browser, and complete the sign-in prompts:\""
echo "  ↳ Copy the link, paste in browser, sign in with your Google account"
echo "  ↳ Once finished, you'll see a verification code in your browser"
echo "  ↳ Paste that code back into the terminal prompt"
echo ""
echo "# Then start the Cloud SQL proxy service and keep Terminal 1 open:"
printf '\033[32m'
cat <<EOF
(
  if ! systemctl --user start cloud-sql-proxy@$CLOUD_SQL_INSTANCE; then
    systemctl --user status cloud-sql-proxy@$CLOUD_SQL_INSTANCE --no-pager -l || true
    exit 1
  fi
  sleeper_pid=
  trap 'if [ -n "\$sleeper_pid" ]; then kill "\$sleeper_pid" 2>/dev/null || true; wait "\$sleeper_pid" 2>/dev/null || true; fi; systemctl --user stop cloud-sql-proxy@$CLOUD_SQL_INSTANCE' EXIT
  trap 'exit 130' INT
  trap 'exit 129' HUP
  echo 'Proxy active. Press Ctrl+C to stop the proxy.'
  while systemctl --user is-active --quiet cloud-sql-proxy@$CLOUD_SQL_INSTANCE; do
    sleep 2 &
    sleeper_pid=\$!
    wait "\$sleeper_pid"
    sleeper_pid=
  done
  echo 'Proxy stopped or its status could not be checked.' >&2
  systemctl --user status cloud-sql-proxy@$CLOUD_SQL_INSTANCE --no-pager -l || true
  exit 1
)
EOF
printf '\033[0m'
echo "  ↳ Proxy runs in background, automatically managed by systemd"
echo "  ↳ Ctrl+C stops the proxy; its service cleans up the socket"
echo "  ↳ Disconnect cleanup is best effort and depends on SSH detecting the disconnect"
echo ""

echo ""
echo "TERMINAL 2: SSH tunnel (keep running)"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo -e "\033[33m# First, get your UID on the bastion:\033[0m"
echo -e "\033[32m REMOTE_UID=\$(gcloud compute ssh $BASTION_VM \\\\\033[0m"
echo -e "\033[32m  --tunnel-through-iap \\\\\033[0m"
echo -e "\033[32m  --zone=$GCP_ZONE \\\\\033[0m"
echo -e "\033[32m  --project=$GCP_PROJECT \\\\\033[0m"
echo -e "\033[32m  --ssh-flag='-o ControlMaster=no' \\\\\033[0m"
echo -e "\033[32m  --command='id -u' | tr -d '\\\\r')\033[0m"
echo ""
echo -e "\033[33m# Verify REMOTE_UID was captured (shows the numeric UID):\033[0m"
echo -e "\033[32m echo \"Detected REMOTE_UID: \$REMOTE_UID\"\033[0m"
echo ""
echo -e "\033[33m# Then run SSH tunnel to the proxy socket:\033[0m"
echo -e "\033[32m gcloud compute ssh $BASTION_VM \\\\\033[0m"
echo -e "\033[32m  --tunnel-through-iap \\\\\033[0m"
echo -e "\033[32m  --zone=$GCP_ZONE \\\\\033[0m"
echo -e "\033[32m  --project=$GCP_PROJECT \\\\\033[0m"
echo -e "\033[32m  --ssh-flag='-o ControlMaster=no' \\\\\033[0m"
echo -e "\033[32m  -- -N -L \"127.0.0.1:$LOCAL_PORT:[/run/user/\${REMOTE_UID}/csql/$CLOUD_SQL_INSTANCE/.s.PGSQL.5432]\"\033[0m"
echo "  ↳ Keep this running — it maintains the SSH tunnel to your proxy socket"
echo ""

echo ""
echo "TERMINAL 3: Connect via any tool (optional example)"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "Once Terminals 1 & 2 are running, your database is accessible at:"
echo -e "  \033[36mHost: 127.0.0.1"
echo -e "  Port: $LOCAL_PORT\033[0m"
echo ""
echo "Example: psql (command line)"
echo -e "\033[32mLOCAL_PORT=$LOCAL_PORT\033[0m"
echo -e "\033[32mDATABASE=$DATABASE\033[0m"
if [[ -n "${IAM_EMAIL:-}" ]]; then
	printf '\033[32mIAM_EMAIL=%q\033[0m\n' "$IAM_EMAIL"
else
	echo -e "\033[32mIAM_EMAIL=\"\${IAM_EMAIL:-\$(gcloud config get-value account)}\"\033[0m"
fi
echo -e "\033[32mPGPASSWORD=\"\$(gcloud auth print-access-token)\" psql \\\\\033[0m"
echo -e "\033[32m  -h 127.0.0.1 \\\\\033[0m"
echo -e "\033[32m  -p \"\$LOCAL_PORT\" \\\\\033[0m"
echo -e "\033[32m  -U \"\$IAM_EMAIL\" \\\\\033[0m"
echo -e "\033[32m  -d \"\$DATABASE\"\033[0m"
