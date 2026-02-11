resource "azurerm_mssql_server" "sqlsrv" {
  for_each = var.mssql_servers

  # Required
  name                = each.value.name
  resource_group_name = each.value.resource_group_name
  location            = each.value.location
  version             = each.value.version
  administrator_login = each.value.administrator_login

  # Optional
  administrator_login_password         = try(each.value.administrator_login_password, null)
  minimum_tls_version                  = try(each.value.minimum_tls_version, null)
  public_network_access_enabled        = try(each.value.public_network_access_enabled, null)
  outbound_network_restriction_enabled = try(each.value.outbound_network_restriction_enabled, null)
  connection_policy                    = try(each.value.connection_policy, null)
  tags                                 = try(each.value.tags, null)

  dynamic "azuread_administrator" {
    for_each = each.value.azuread_administrator != null ? [each.value.azuread_administrator] : []

    content {
      login_username = azuread_administrator.value.login_username
      object_id      = azuread_administrator.value.object_id
      tenant_id      = azuread_administrator.value.tenant_id
    }
  }

  dynamic "identity" {
    for_each = each.value.identity != null ? [each.value.identity] : []

    content {
      type         = identity.value.type
      identity_ids = try(identity.value.identity_ids, null)
    }
  }
}
