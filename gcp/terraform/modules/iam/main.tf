locals {
  merged_custom_roles = {
    for role_id, role in merge(
      var.global_custom_roles,
      var.env.environment_custom_roles,
      var.custom_roles
      ) : role_id => merge(role, {
        permissions = distinct(concat(
          role.permissions,
          var.developer_bastion != null && role_id == "roledeveloper" ? ["compute.projects.get"] : []
        ))
    })
  }

  managed_sa_resource_bindings = flatten([
    for sa_name, sa_attrs in var.service_accounts : [
      for role_entry in sa_attrs.resource_roles != null ? sa_attrs.resource_roles : [] : [
        for role in role_entry.roles : {
          sa_name       = sa_name
          member        = null
          role          = role
          resource      = role_entry.resource
          resource_type = role_entry.resource_type
          is_managed_sa = true
        }
      ]
    ]
  ])

  generic_resource_bindings = flatten([
    for binding in var.resource_iam_bindings : [
      for member in binding.members : [
        for role in binding.roles : {
          sa_name       = null
          member        = can(regex(":", member)) ? member : "user:${member}"
          role          = role
          resource      = binding.resource
          resource_type = binding.resource_type
          is_managed_sa = false
        }
      ]
    ]
  ])

  developer_members = distinct([
    for binding in local.merged_iam_bindings : binding.member
    if binding.role == "projects/${var.project_id}/roles/roledeveloper"
  ])

  developer_bastion_bindings = var.developer_bastion == null ? [] : flatten([
    for member in local.developer_members : [
      for grant in [
        { resource_type = "compute_instance", role = "roles/compute.osLogin" },
        { resource_type = "iap_tunnel_instance", role = "roles/iap.tunnelResourceAccessor" }
        ] : {
        sa_name       = null
        member        = member
        role          = grant.role
        resource      = "${var.developer_bastion.zone}/${var.developer_bastion.instance}"
        resource_type = grant.resource_type
        is_managed_sa = false
      }
    ]
  ])

  resource_iam_bindings = distinct(concat(
    local.managed_sa_resource_bindings,
    local.generic_resource_bindings,
    local.developer_bastion_bindings
  ))
}

resource "google_service_account" "sa" {
  for_each     = var.service_accounts
  project      = var.project_id
  account_id   = each.key
  display_name = each.key
  description  = each.value.description
  disabled     = each.value.disabled
}

resource "google_project_iam_member" "iam_members" {
  for_each = {
    for combo in flatten([
      for sa_name, sa_attrs in var.service_accounts : [
        for role in sa_attrs.roles != null ? sa_attrs.roles : [] : {
          sa_name = sa_name
          role    = role
        }
      ]
    ]) : "${var.project_id}-${combo.sa_name}-${combo.role}" => combo
  }

  project = var.project_id
  role    = each.value.role
  member  = "serviceAccount:${google_service_account.sa[each.value.sa_name].email}"
}

resource "google_project_iam_member" "external_iam_members" {
  for_each = {
    for combo in flatten([
      for sa_name, sa_attrs in var.service_accounts : [
        for role in sa_attrs.external_roles != null ? sa_attrs.external_roles : [] : [
          for single_role in role.roles : {
            sa_name    = sa_name
            role       = single_role
            project_id = role.project_id
          }
        ]
      ]
    ]) : "${combo.project_id}-${combo.sa_name}-${combo.role}" => combo
  }

  project = each.value.project_id
  role    = each.value.role
  member  = "serviceAccount:${google_service_account.sa[each.value.sa_name].email}"
}

resource "google_project_iam_custom_role" "custom_roles" {
  for_each    = local.merged_custom_roles
  project     = var.project_id
  role_id     = each.key
  title       = each.value.title
  permissions = each.value.permissions
  description = each.value.description
}

resource "google_cloud_run_service_iam_member" "resource_iam_members" {
  for_each = { for combo in local.resource_iam_bindings :
    (combo.is_managed_sa ? "${combo.sa_name}-${combo.role}-${combo.resource}" : "${combo.member}-${combo.role}-${combo.resource}") => combo
    if combo.resource_type == "cloud_run"
  }

  service = each.value.resource
  role    = each.value.role
  member  = each.value.is_managed_sa ? "serviceAccount:${google_service_account.sa[each.value.sa_name].email}" : each.value.member
}

resource "google_storage_bucket_iam_member" "resource_iam_members" {
  for_each = {
    for combo in local.resource_iam_bindings :
    (combo.is_managed_sa ? "${combo.sa_name}-${combo.role}-${combo.resource}" : "${combo.member}-${combo.role}-${combo.resource}") => combo
    if combo.resource_type == "storage_bucket"
  }

  bucket = each.value.resource
  role   = each.value.role
  member = each.value.is_managed_sa ? "serviceAccount:${google_service_account.sa[each.value.sa_name].email}" : each.value.member

  # Custom role names arrive as strings in tfvars, so their creation needs an explicit dependency.
  depends_on = [google_project_iam_custom_role.custom_roles]
}

resource "google_secret_manager_secret_iam_member" "resource_iam_members" {
  for_each = {
    for combo in local.resource_iam_bindings :
    (combo.is_managed_sa ? "${combo.sa_name}-${combo.role}-${combo.resource}" : "${combo.member}-${combo.role}-${combo.resource}") => combo
    if combo.resource_type == "secret_manager"
  }

  secret_id = each.value.resource
  role      = each.value.role
  member    = each.value.is_managed_sa ? "serviceAccount:${google_service_account.sa[each.value.sa_name].email}" : each.value.member
}


resource "google_pubsub_topic_iam_member" "resource_iam_members" {
  for_each = {
    for combo in local.resource_iam_bindings :
    (combo.is_managed_sa ? "${combo.sa_name}-${combo.role}-${combo.resource}" : "${combo.member}-${combo.role}-${combo.resource}") => combo
    if combo.resource_type == "pubsub_topic"
  }

  topic  = each.value.resource
  role   = each.value.role
  member = each.value.is_managed_sa ? "serviceAccount:${google_service_account.sa[each.value.sa_name].email}" : each.value.member
}


resource "google_bigquery_dataset_iam_member" "resource_iam_members" {
  for_each = {
    for combo in local.resource_iam_bindings :
    (combo.is_managed_sa ? "${combo.sa_name}-${combo.role}-${combo.resource}" : "${combo.member}-${combo.role}-${combo.resource}") => combo
    if combo.resource_type == "bigquery_dataset"
  }

  project    = var.project_id
  dataset_id = each.value.resource
  role       = each.value.role
  member     = each.value.is_managed_sa ? "serviceAccount:${google_service_account.sa[each.value.sa_name].email}" : each.value.member
}


resource "google_bigquery_table_iam_member" "resource_iam_members" {
  for_each = {
    for combo in local.resource_iam_bindings :
    (combo.is_managed_sa ? "${combo.sa_name}-${combo.role}-${combo.resource}" : "${combo.member}-${combo.role}-${combo.resource}") => combo
    if combo.resource_type == "bigquery_table"
  }

  project    = var.project_id
  dataset_id = split(".", each.value.resource)[0]
  table_id   = split(".", each.value.resource)[1]
  role       = each.value.role
  member     = each.value.is_managed_sa ? "serviceAccount:${google_service_account.sa[each.value.sa_name].email}" : each.value.member
}


resource "google_artifact_registry_repository_iam_member" "resource_iam_members" {
  for_each = {
    for combo in local.resource_iam_bindings :
    (combo.is_managed_sa ? "${combo.sa_name}-${combo.role}-${combo.resource}" : "${combo.member}-${combo.role}-${combo.resource}") => combo
    if combo.resource_type == "artifact_registry"
  }

  repository = each.value.resource
  role       = each.value.role
  member     = each.value.is_managed_sa ? "serviceAccount:${google_service_account.sa[each.value.sa_name].email}" : each.value.member
}


resource "google_service_account_iam_member" "resource_iam_members" {
  for_each = { for combo in local.resource_iam_bindings :
    (combo.is_managed_sa ? "${combo.sa_name}-${combo.role}-${combo.resource}" : "${combo.member}-${combo.role}-${combo.resource}") => combo
    if combo.resource_type == "sa_iam_member"
  }

  service_account_id = each.value.resource
  role               = each.value.role
  member             = each.value.is_managed_sa ? "serviceAccount:${google_service_account.sa[each.value.sa_name].email}" : each.value.member
}

resource "google_compute_instance_iam_member" "resource_iam_members" {
  for_each = { for combo in local.resource_iam_bindings :
    (combo.is_managed_sa ? "${combo.sa_name}-${combo.role}-${combo.resource}" : "${combo.member}-${combo.role}-${combo.resource}") => combo
    if combo.resource_type == "compute_instance"
  }

  # resource format: "<zone>/<instance_name>"
  project       = var.project_id
  zone          = split("/", each.value.resource)[0]
  instance_name = split("/", each.value.resource)[1]
  role          = each.value.role
  member        = each.value.is_managed_sa ? "serviceAccount:${google_service_account.sa[each.value.sa_name].email}" : each.value.member
}

resource "google_iap_tunnel_instance_iam_member" "resource_iam_members" {
  for_each = { for combo in local.resource_iam_bindings :
    (combo.is_managed_sa ? "${combo.sa_name}-${combo.role}-${combo.resource}" : "${combo.member}-${combo.role}-${combo.resource}") => combo
    if combo.resource_type == "iap_tunnel_instance"
  }

  project  = var.project_id
  zone     = split("/", each.value.resource)[0]
  instance = split("/", each.value.resource)[1]
  role     = each.value.role
  member   = each.value.is_managed_sa ? "serviceAccount:${google_service_account.sa[each.value.sa_name].email}" : each.value.member
}

locals {
  merged_iam_bindings = distinct(flatten([
    for binding in concat(var.global_iam_bindings, var.env.iam_bindings, var.iam_bindings) : [
      for member in binding.members : {
        role   = (startswith(binding.role, "roles/") || startswith(binding.role, "projects/")) ? binding.role : "projects/${var.project_id}/roles/${binding.role}"
        member = can(regex(":", member)) ? member : "user:${member}"
      }
    ]
  ]))
}

resource "google_project_iam_member" "user_iam_members" {
  for_each = {
    for combo in local.merged_iam_bindings : "${combo.role}-${combo.member}" => combo
  }

  project = var.project_id
  role    = each.value.role
  member  = each.value.member

  depends_on = [google_project_iam_custom_role.custom_roles]
}
