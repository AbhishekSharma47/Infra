variable "mssql_servers" {
  description = "Map of MSSQL Servers to create"
  type = map(object({

    # -------- REQUIRED --------
    name                = string
    resource_group_name = string
    location            = string
    version             = string
    administrator_login = string

    # -------- OPTIONAL --------
    administrator_login_password = optional(string)
    minimum_tls_version          = optional(string)
    public_network_access_enabled = optional(bool)
    outbound_network_restriction_enabled = optional(bool)
    connection_policy            = optional(string)
    tags                          = optional(map(string))

    azuread_administrator = optional(object({
      login_username = string
      object_id      = string
      tenant_id      = string
    }))

    identity = optional(object({
      type         = string
      identity_ids = optional(list(string))
    }))
  }))
}
