variable "project_id" {
  type = string
}

variable "service_accounts" {
  type = map(object({
    roles = optional(list(string), [])
    external_roles = optional(list(object({
      roles      = list(string)
      project_id = string
    })), [])
    resource_roles = optional(list(object({
      resource      = string
      roles         = list(string)
      resource_type = string
    })), [])
    description = optional(string, "Managed by Terraform")
    disabled    = optional(bool, false)
  }))
}

variable "custom_roles" {
  type = map(object({
    title       = string
    permissions = list(string)
    description = optional(string, "Custom role managed by Terraform")
  }))
}

variable "global_custom_roles" {
  type = map(object({
    title       = string
    permissions = list(string)
    description = optional(string, "Custom role managed by Terraform")
  }))
  default = {}
}

variable "env" {
  type = object({
    environment_custom_roles = optional(map(object({
      title       = string
      permissions = list(string)
      description = optional(string, "Custom role managed by Terraform")
    })), {})
    iam_bindings = optional(list(object({
      role    = string
      members = list(string)
    })), [])
  })
  default = {}
}

variable "global_iam_bindings" {
  type = list(object({
    role    = string
    members = list(string)
  }))
  default = []
}

variable "iam_bindings" {
  type = list(object({
    role    = string
    members = list(string)
  }))
  default = []
}

variable "resource_iam_bindings" {
  description = "List of resource-level IAM bindings to apply"
  type = list(object({
    resource      = string
    roles         = list(string)
    members       = list(string)
    resource_type = string
  }))
  default = []
}

variable "developer_bastion" {
  description = "Optional bastion VM receiving OS Login and IAP grants for this project's roledeveloper members."
  type = object({
    zone     = string
    instance = string
  })
  default = null
}
