#!/usr/bin/env bash
set -euo pipefail

# Interactive shell alias generator for Cloud SQL bastion workflow
# Usage: ./setup-session.sh

BASTION_VM="${1:-sql-bastion-2026-11-13--225455}"
CLOUD_SQL_INSTANCE="${2:-a083gt-dev:northamerica-northeast1:businesses-db-dev}"
DATABASE="${3:-business}"
GCP_PROJECT="${GCP_PROJECT:-c4hnrd-dev}"
GCP_ZONE="${GCP_ZONE:-northamerica-northeast1-a}"
LOCAL_PORT="${4:-5433}"

cat << 'EOF'

╔═══════════════════════════════════════════════════════════════════════════╗
║                     Cloud SQL Bastion Workflow                            ║
║                                                                           ║
║  Open 2 terminal windows and run these commands:                          ║
║  Then connect via any tool (psql, VS Code, DBeaver, etc.)                 ║
╚═══════════════════════════════════════════════════════════════════════════╝

EOF

echo "TERMINAL 1: SSH to bastion + start proxy"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo -e "\033[32mgcloud compute ssh $BASTION_VM \\\\\033[0m"
echo -e "\033[32m  --tunnel-through-iap \\\\\033[0m"
echo -e "\033[32m  --zone=$GCP_ZONE \\\\\033[0m"
echo -e "\033[32m  --project=$GCP_PROJECT\033[0m"
echo ""
echo "# Then on bastion, run:"
echo -e "\033[32mgcloud auth application-default login --no-launch-browser\033[0m"
echo "  ↳ You will see: \"Do you want to continue (Y/n)?\" — type Y"
echo "  ↳ Then: \"Go to the following link in your browser, and complete the sign-in prompts:\""
echo "  ↳ Copy the link, paste in browser, sign in with your Google account"
echo "  ↳ Once finished, you'll see a verification code in your browser"
echo "  ↳ Paste that code back into the terminal prompt"
echo ""
echo -e "\033[32mstart-cloud-sql-proxy --private-ip --auto-iam-authn $CLOUD_SQL_INSTANCE\033[0m"
echo "  ↳ Keep this running — it prints \"Listening on /run/user/...\""
echo ""

echo ""
echo "TERMINAL 2: SSH tunnel (keep running in background)"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo -e "\033[33m# First, get your UID on the bastion:\033[0m"
echo -e "\033[32mREMOTE_UID=\$(gcloud compute ssh sql-bastion-2026-11-13--225455 \\\\\033[0m"
echo -e "\033[32m  --tunnel-through-iap \\\\\033[0m"
echo -e "\033[32m  --zone=northamerica-northeast1-a \\\\\033[0m"
echo -e "\033[32m  --project=c4hnrd-dev \\\\\033[0m"
echo -e "\033[32m  --command='id -u' 2>/dev/null | tr -d '\\\\r')\033[0m"
echo ""
echo -e "\033[33m# Then run tunnel:\033[0m"
echo -e "\033[32mgcloud compute ssh sql-bastion-2026-11-13--225455 \\\\\033[0m"
echo -e "\033[32m  --tunnel-through-iap \\\\\033[0m"
echo -e "\033[32m  --zone=northamerica-northeast1-a \\\\\033[0m"
echo -e "\033[32m  --project=c4hnrd-dev \\\\\033[0m"
echo -e "\033[32m  -- -N -L \"127.0.0.1:5433:[/run/user/\${REMOTE_UID}/csql/a083gt-dev:northamerica-northeast1:businesses-db-dev/.s.PGSQL.5432]\"\033[0m"
echo ""

echo ""
echo "TERMINAL 3: Connect via any tool (optional example)"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "Once Terminals 1 & 2 are running, your database is accessible at:"
echo -e "  \033[36mHost: 127.0.0.1"
echo -e "  Port: 5433\033[0m"
echo ""
echo "Example: psql (command line)"
echo -e "\033[32mIAM_EMAIL=\$(gcloud config get-value account)\033[0m"
echo -e "\033[32mPGPASSWORD=\"\$(gcloud auth print-access-token)\" psql \\\\\033[0m"
echo -e "\033[32m  -h 127.0.0.1 \\\\\033[0m"
echo -e "\033[32m  -p 5433 \\\\\033[0m"
echo -e "\033[32m  -U \"\$IAM_EMAIL\" \\\\\033[0m"
echo -e "\033[32m  -d business\033[0m"
