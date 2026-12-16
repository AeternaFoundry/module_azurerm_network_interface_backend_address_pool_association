variable "network_interface_backend_address_pool_associations" {
  description = <<EOT
Map of network_interface_backend_address_pool_associations, attributes below
Required:
    - backend_address_pool_id
    - ip_configuration_name
    - network_interface_id
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
EOT

  type = map(object({
    backend_address_pool_id = string
    ip_configuration_name   = string
    network_interface_id    = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.network_interface_backend_address_pool_associations : (
        can(regex("^(/[^/]+/[^/]+)+$", v.network_interface_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.network_interface_backend_address_pool_associations : (
        length(v.ip_configuration_name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.network_interface_backend_address_pool_associations : (
        can(regex("^(/[^/]+/[^/]+)+$", v.backend_address_pool_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
}

