# Cloud SQL Bastion Setup

Generic, multi-user Cloud SQL bastion proxy on GCP with IAM authentication.

## Developer Workflow

## Configuration

Edit these values in
 ```bash
./setup-session.sh
``` 

to match your environment:

```bash
export BASTION_VM="sql-bastion-2026-11-13--225455"
export GCP_PROJECT="c4hnrd-dev"
export GCP_ZONE="northamerica-northeast1-a"
export CLOUD_SQL_INSTANCE="a083gt-dev:northamerica-northeast1:businesses-db-dev"
export DATABASE="business"
export IAM_EMAIL="andriy.bolyachevets@gov.bc.ca"
export LOCAL_PORT="5433"
```

### Quick Reference

Print copy-paste commands for all 3 terminals:

```bash
./setup-session.sh
```

### Standard Workflow (2+ terminals)

These 3 steps must run simultaneously. You can copy-paste each command from the output of `./setup-session.sh`.
You will need at leats 2 terminals running (first to run start proxy on the bastion, second to create ssh tunnel, and optional third to run smth like psql)