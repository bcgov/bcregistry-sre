#!/usr/bin/env bash
set -euo pipefail

### ============================================================
###  SETUP VARIABLES
### ============================================================

ENV="test"
LABEL="Test"

VPC_NETWORK="bcr-vpc-${ENV}"
VPC_HOST_PROJECT="c4hnrd"
VPC_HOST_PROJECT_ID="${VPC_HOST_PROJECT}-${ENV}"

VPC_SUBNET="bcr-common-${ENV}-montreal"
REGION="northamerica-northeast1"
ZONE="northamerica-northeast1-a"

APP="sql-bastion"
TAGS="${APP}"

MACHINE_TYPE="e2-small"
BOOT_DISK_SIZE="20GiB"

INSTANCE_TEMPLATE="${APP}-vm-tmpl-${ENV}"

CLOUD_SQL_PROXY_VERSION="v2.28.0"

DEVICE_NAME="${APP}-disk-${ENV}"

### ============================================================
###  STARTUP SCRIPT
### ============================================================

STARTUP_SCRIPT=$(cat <<EOF
#!/bin/bash
set -euo pipefail

export DEBIAN_FRONTEND=noninteractive

apt-get update
apt-get install -y ca-certificates curl gnupg

# Configure Google Cloud CLI repository
install -d -m 0755 /usr/share/keyrings

curl -fsSL https://packages.cloud.google.com/apt/doc/apt-key.gpg \\
  | gpg --dearmor --yes -o /usr/share/keyrings/cloud.google.gpg

chmod 644 /usr/share/keyrings/cloud.google.gpg

echo "deb [signed-by=/usr/share/keyrings/cloud.google.gpg] https://packages.cloud.google.com/apt cloud-sdk main" \\
  > /etc/apt/sources.list.d/google-cloud-sdk.list

apt-get update
apt-get install -y google-cloud-cli

# Configure SSH to detect closed sessions in 30 seconds
mkdir -p /etc/ssh/sshd_config.d
cat > /etc/ssh/sshd_config.d/99-bastion-cleanup.conf <<'SSH_CONFIG'
ClientAliveInterval 10
ClientAliveCountMax 3
SSH_CONFIG
systemctl reload ssh

# Kill user systemd services immediately when all SSH sessions close
mkdir -p /etc/systemd/logind.conf.d
cat > /etc/systemd/logind.conf.d/99-no-linger.conf <<'LOGIND_CONFIG'
[Login]
KillUserProcesses=yes
UserStopDelaySec=1
LOGIND_CONFIG
systemctl restart systemd-logind

# Install Cloud SQL Auth Proxy
proxy_version_matches() {
  local version_output
  version_output="\$("\$1" --version 2>/dev/null)" || return 1
  [[ "\$version_output" == "cloud-sql-proxy version ${CLOUD_SQL_PROXY_VERSION#v}" || \\
     "\$version_output" == "cloud-sql-proxy version ${CLOUD_SQL_PROXY_VERSION#v}+"* ]]
}

if [[ ! -x /usr/local/bin/cloud-sql-proxy ]] || \\
   ! proxy_version_matches /usr/local/bin/cloud-sql-proxy; then
  (
    proxy_tmp="\$(mktemp /usr/local/bin/.cloud-sql-proxy.XXXXXX)"
    trap 'rm -f -- "\$proxy_tmp"' EXIT
    curl -fsSL -o "\$proxy_tmp" \\
      https://storage.googleapis.com/cloud-sql-connectors/cloud-sql-proxy/${CLOUD_SQL_PROXY_VERSION}/cloud-sql-proxy.linux.amd64
    chmod 755 "\$proxy_tmp"
    if ! proxy_version_matches "\$proxy_tmp"; then
      echo "ERROR: Downloaded Cloud SQL Proxy has an unexpected version." >&2
      exit 1
    fi
    mv -f -- "\$proxy_tmp" /usr/local/bin/cloud-sql-proxy
  )
fi

# Install per-user Cloud SQL Proxy launcher
cat > /usr/local/bin/start-cloud-sql-proxy <<'PROXY_WRAPPER'
#!/usr/bin/env bash
set -euo pipefail

USER_ID="\$(id -u)"
RUNTIME_DIR="/run/user/\${USER_ID}"

if [[ ! -d "\$RUNTIME_DIR" ]] || \\
   [[ "\$(stat -c %u "\$RUNTIME_DIR")" != "\$USER_ID" ]]; then
  echo "ERROR: User runtime directory is unavailable." >&2
  echo "Check that the SSH session has a systemd user runtime directory." >&2
  exit 1
fi

SOCKET_DIR="\${RUNTIME_DIR}/csql"
mkdir -p "\$SOCKET_DIR"
chmod 700 "\$SOCKET_DIR"

echo "Using private socket directory: \$SOCKET_DIR"

exec /usr/local/bin/cloud-sql-proxy \\
  --unix-socket="\$SOCKET_DIR" \\
  "\$@"
PROXY_WRAPPER

chmod 755 /usr/local/bin/start-cloud-sql-proxy

# Install systemd user service template for Cloud SQL proxy
mkdir -p /etc/systemd/user

cat > /etc/systemd/user/cloud-sql-proxy@.service <<'SYSTEMD_TEMPLATE'
[Unit]
Description=Cloud SQL Auth Proxy for %i

[Service]
Type=notify
NotifyAccess=main
ExecStart=/usr/local/bin/start-cloud-sql-proxy --private-ip --auto-iam-authn %i
ExecStopPost=/bin/rm -rf /run/user/%U/csql/%i
Restart=no
TimeoutStartSec=60
TimeoutStopSec=15
KillSignal=SIGTERM
RuntimeMaxSec=28800
SYSTEMD_TEMPLATE

cat > /usr/local/bin/cleanup-cloud-sql-credentials <<'CREDENTIAL_CLEANUP'
#!/usr/bin/env bash
set -euo pipefail

USER_ENTRY="\$(getent passwd "\$(id -u)")"
IFS=: read -r user_name password_field user_id group_id user_info home_dir login_shell <<< "\$USER_ENTRY"
export HOME="\$home_dir"
export CLOUDSDK_CONFIG="\$home_dir/.config/gcloud"
ADC_FILE="\$CLOUDSDK_CONFIG/application_default_credentials.json"

[[ -f "\$ADC_FILE" || -L "\$ADC_FILE" ]] || exit 0

if ! /usr/bin/timeout --kill-after=5s 20s /usr/bin/gcloud auth application-default revoke --quiet </dev/null; then
  echo "WARNING: ADC revocation failed for \$user_name; removing the local credential file only." >&2
fi
/bin/rm -f -- "\$ADC_FILE"
CREDENTIAL_CLEANUP
chmod 755 /usr/local/bin/cleanup-cloud-sql-credentials

# Revoke shared ADC only after the entire user manager has stopped.
mkdir -p /etc/systemd/system/user@.service.d
cat > /etc/systemd/system/user@.service.d/99-cloud-sql-credentials.conf <<'CREDENTIAL_UNIT'
[Service]
ExecStopPost=/usr/local/bin/cleanup-cloud-sql-credentials
CREDENTIAL_UNIT
systemctl daemon-reload

echo "Bastion setup complete."
echo "Each developer must authenticate with their own ADC credentials."
echo "Proxy will be started via: systemctl --user start cloud-sql-proxy@INSTANCE_NAME"
echo "Proxy automatically stops and cleans up sockets when last SSH session closes."
echo "User-manager shutdown attempts ADC revocation and removes the local ADC file."
EOF
)

### ============================================================
###  INSTANCE TEMPLATE
### ============================================================

# Helper: delete an existing instance template before recreation
cleanup_instance_template() {
  local TMPL_NAME="$1"
  local PROJ="$2"

  if gcloud compute instance-templates describe "$TMPL_NAME" \
       --project="$PROJ" &>/dev/null; then
    echo "  ⚠ Instance template '$TMPL_NAME' already exists — deleting..."
    gcloud compute instance-templates delete "$TMPL_NAME" \
      --project="$PROJ" --quiet
  fi
}

echo "➤ Creating bastion instance template..."

cleanup_instance_template "$INSTANCE_TEMPLATE" "$VPC_HOST_PROJECT_ID"

# Boot image: Debian with Google Cloud CLI and Cloud SQL Auth Proxy installed.
# Developers use their own ADC credentials to authenticate and run proxy processes.
gcloud compute instance-templates create "$INSTANCE_TEMPLATE" \
  --project="$VPC_HOST_PROJECT_ID" \
  --machine-type="$MACHINE_TYPE" \
  --network-interface=network=projects/$VPC_HOST_PROJECT_ID/global/networks/$VPC_NETWORK,subnet=projects/$VPC_HOST_PROJECT_ID/regions/$REGION/subnetworks/$VPC_SUBNET,stack-type=IPV4_ONLY,no-address \
  --metadata=google-logging-enabled=true,env=$ENV,label=$LABEL,zone=$ZONE,block-project-ssh-keys=TRUE,enable-oslogin=TRUE \
  --metadata-from-file=startup-script=<(echo "$STARTUP_SCRIPT") \
  --maintenance-policy=MIGRATE \
  --provisioning-model=STANDARD \
  --no-service-account \
  --no-scopes \
  --tags="$TAGS" \
  --create-disk=auto-delete=yes,boot=yes,device-name="$DEVICE_NAME",image-family=debian-12,image-project=debian-cloud,mode=rw,size="$BOOT_DISK_SIZE",type=pd-balanced \
  --shielded-secure-boot \
  --shielded-vtpm \
  --shielded-integrity-monitoring

### ============================================================
###  CREATE VM
### ============================================================

NEW_VM="${APP}-$(date -u +"%Y-%m-%d--%H%M%S")"

echo "➤ Creating bastion VM: $NEW_VM from template $INSTANCE_TEMPLATE"
gcloud compute instances create "$NEW_VM" \
  --source-instance-template "$INSTANCE_TEMPLATE" \
  --zone "$ZONE" \
  --project "$VPC_HOST_PROJECT_ID"

echo "✔ SQL bastion VM created successfully!"
echo "  VM name: $NEW_VM"
echo "  Startup installation runs asynchronously."
echo "  Verify installation before allowing developers to connect."
echo ""

cat <<EOF

## Generic Cloud SQL Bastion Deployment

VM '$NEW_VM' is now running with:
  - Google Cloud CLI
  - Cloud SQL Auth Proxy v${CLOUD_SQL_PROXY_VERSION}
  - OS Login enabled
  - No default proxy service or attached service account

### Security Notes

- Each developer authenticates with their own ADC credentials on the bastion.
- Proxy processes run under individual user accounts, not a shared VM service account.
- Unix socket directories are private to each user (\`chmod 700\`).
- Multiple developers can use the same bastion with separate socket directories.
- After the last login session ends, user-manager shutdown revokes ADC on a best-effort basis and deletes the local ADC file.
- Remaining sessions or enabled lingering delay cleanup; crashes can bypass it. Network failures prevent server-side revocation, not local deletion.

EOF
