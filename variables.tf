variable "arc_kubernetes_cluster_extensions" {
  description = <<EOT
Map of arc_kubernetes_cluster_extensions, attributes below
Required:
    - cluster_id
    - extension_type
    - name
    - identity (block):
        - type (required)
Optional:
    - configuration_protected_settings
    - configuration_settings
    - release_namespace
    - release_train
    - target_namespace
    - version
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    cluster_id                       = string
    extension_type                   = string
    name                             = string
    configuration_protected_settings = optional(map(string))
    configuration_settings           = optional(map(string))
    release_namespace                = optional(string)
    release_train                    = optional(string)
    target_namespace                 = optional(string)
    version                          = optional(string)
    identity = object({
      type = string
    })
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.arc_kubernetes_cluster_extensions : (
        can(regex("^[a-zA-Z0-9][a-zA-Z0-9-.]{0,252}$", v.name))
      )
    ])
    error_message = "name must be between 1 and 253 characters in length and may contain only letters, numbers, periods (.), hyphens (-), and must begin with a letter or number."
  }
  validation {
    condition = alltrue([
      for k, v in var.arc_kubernetes_cluster_extensions : (
        can(regex("^(/[^/]+/[^/]+)+$", v.cluster_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.arc_kubernetes_cluster_extensions : (
        length(v.extension_type) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.arc_kubernetes_cluster_extensions : (
        contains(["SystemAssigned"], v.identity.type)
      )
    ])
    error_message = "must be one of: \"SystemAssigned\""
  }
  validation {
    condition = alltrue([
      for k, v in var.arc_kubernetes_cluster_extensions : (
        v.configuration_protected_settings == null || (alltrue([for x in v.configuration_protected_settings : length(x) > 0]))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.arc_kubernetes_cluster_extensions : (
        v.configuration_settings == null || (alltrue([for x in v.configuration_settings : length(x) > 0]))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.arc_kubernetes_cluster_extensions : (
        v.release_train == null || (length(v.release_train) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.arc_kubernetes_cluster_extensions : (
        v.release_namespace == null || (length(v.release_namespace) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.arc_kubernetes_cluster_extensions : (
        v.target_namespace == null || (length(v.target_namespace) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.arc_kubernetes_cluster_extensions : (
        v.version == null || (length(v.version) > 0)
      )
    ])
    error_message = "must not be empty"
  }
}

