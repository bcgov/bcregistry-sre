# Cloud SQL Bastion Setup

Generic, multi-user Cloud SQL bastion proxy on GCP with IAM authentication.

## Required access

The SSH workflow requires `roles/compute.osLogin` on the bastion VM,
`roles/iap.tunnelResourceAccessor` on its IAP tunnel, and project-level
`compute.projects.get` for `gcloud compute ssh`. Sudo access is not required.
The proxy uses the user's ADC credentials and requires Cloud SQL connect and
IAM login permissions in the database project, plus existing database grants.

### Automatic developer access

Set `developer_bastion` in a Terraform project configuration to grant that
project's `roledeveloper` members access to one bastion:

```hcl
developer_bastion = {
  zone     = "northamerica-northeast1-a"
  instance = "sql-bastion-2026-11-19--234730"
}
```

The IAM module derives members from the project's effective developer bindings
(global, environment, and project configuration), not live IAM membership.
It grants OS Login and IAP tunnel access only to the configured VM.
Adding or removing developer members updates these grants on the next apply;
explicit resource grants are preserved.

Only `common-test` currently opts in. The module adds `compute.projects.get`
to the `roledeveloper` custom role only in projects with a configured developer
bastion. Other projects' roles remain unchanged. Production remains opt-in: configuring a
production bastion grants standing access to its developer members.
Database users and database grants are unchanged.

From `gcp/terraform`, validate this behavior without cloud changes using
`terraform test -filter=tests/developer_bastion.tftest.hcl`. The tests use a mock
Google provider.

## Developer Workflow

## Configuration

The script defaults to the test bastion and business database. Override values
with environment variables, or pass positional arguments for the bastion VM,
Cloud SQL instance, database, and local port:

```bash
export BASTION_VM="sql-bastion-2026-11-19--234730"
export GCP_PROJECT="c4hnrd-test"
export GCP_ZONE="northamerica-northeast1-a"
export CLOUD_SQL_INSTANCE="a083gt-test:northamerica-northeast1:businesses-db-test"
export DATABASE="business"
export LOCAL_PORT="5435"
export IAM_EMAIL="your.name@gov.bc.ca"

./setup-session.sh
```

### Standard Workflow (2+ terminals)

You can copy-paste each command from the output of `./setup-session.sh`.
You will need at least 2 terminals running (first to run start proxy on the bastion, second to create ssh tunnel, and optional third to run smth like psql)