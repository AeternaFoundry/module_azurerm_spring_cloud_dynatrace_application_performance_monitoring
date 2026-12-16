variable "spring_cloud_dynatrace_application_performance_monitorings" {
  description = <<EOT
Map of spring_cloud_dynatrace_application_performance_monitorings, attributes below
Required:
    - connection_point
    - name
    - spring_cloud_service_id
    - tenant (or both of the two fields below)
    - tenant_key_vault_id (with tenant_key_vault_secret_name, reads tenant from Key Vault instead)
    - tenant_key_vault_secret_name (with tenant_key_vault_id, reads tenant from Key Vault instead)
    - tenant_token (or both of the two fields below)
    - tenant_token_key_vault_id (with tenant_token_key_vault_secret_name, reads tenant_token from Key Vault instead)
    - tenant_token_key_vault_secret_name (with tenant_token_key_vault_id, reads tenant_token from Key Vault instead)
Optional:
    - api_token
    - api_token_key_vault_id (with api_token_key_vault_secret_name, reads api_token from Key Vault instead)
    - api_token_key_vault_secret_name (with api_token_key_vault_id, reads api_token from Key Vault instead)
    - api_url
    - environment_id
    - globally_enabled
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    connection_point                   = string
    name                               = string
    spring_cloud_service_id            = string
    tenant                             = optional(string)
    tenant_key_vault_id                = optional(string)
    tenant_key_vault_secret_name       = optional(string)
    tenant_token                       = optional(string)
    tenant_token_key_vault_id          = optional(string)
    tenant_token_key_vault_secret_name = optional(string)
    api_token                          = optional(string)
    api_token_key_vault_id             = optional(string)
    api_token_key_vault_secret_name    = optional(string)
    api_url                            = optional(string)
    environment_id                     = optional(string)
    globally_enabled                   = optional(bool)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.spring_cloud_dynatrace_application_performance_monitorings : (
        v.tenant != null || (v.tenant_key_vault_id != null && v.tenant_key_vault_secret_name != null)
      )
    ])
    error_message = "must set tenant, or both tenant_key_vault_id and tenant_key_vault_secret_name"
  }
  validation {
    condition = alltrue([
      for k, v in var.spring_cloud_dynatrace_application_performance_monitorings : (
        v.tenant_token != null || (v.tenant_token_key_vault_id != null && v.tenant_token_key_vault_secret_name != null)
      )
    ])
    error_message = "must set tenant_token, or both tenant_token_key_vault_id and tenant_token_key_vault_secret_name"
  }
  validation {
    condition = alltrue([
      for k, v in var.spring_cloud_dynatrace_application_performance_monitorings : (
        (v.tenant_key_vault_id == null) == (v.tenant_key_vault_secret_name == null)
      )
    ])
    error_message = "must set both tenant_key_vault_id and tenant_key_vault_secret_name, or neither"
  }
  validation {
    condition = alltrue([
      for k, v in var.spring_cloud_dynatrace_application_performance_monitorings : (
        (v.tenant_token_key_vault_id == null) == (v.tenant_token_key_vault_secret_name == null)
      )
    ])
    error_message = "must set both tenant_token_key_vault_id and tenant_token_key_vault_secret_name, or neither"
  }
  validation {
    condition = alltrue([
      for k, v in var.spring_cloud_dynatrace_application_performance_monitorings : (
        (v.api_token_key_vault_id == null) == (v.api_token_key_vault_secret_name == null)
      )
    ])
    error_message = "must set both api_token_key_vault_id and api_token_key_vault_secret_name, or neither"
  }
  validation {
    condition = alltrue([
      for k, v in var.spring_cloud_dynatrace_application_performance_monitorings : (
        length(v.name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.spring_cloud_dynatrace_application_performance_monitorings : (
        length(v.connection_point) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.spring_cloud_dynatrace_application_performance_monitorings : (
        v.tenant == null || (length(v.tenant) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.spring_cloud_dynatrace_application_performance_monitorings : (
        v.tenant_token == null || (length(v.tenant_token) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.spring_cloud_dynatrace_application_performance_monitorings : (
        v.api_token == null || (length(v.api_token) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.spring_cloud_dynatrace_application_performance_monitorings : (
        v.environment_id == null || (length(v.environment_id) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  # Note: 3 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

