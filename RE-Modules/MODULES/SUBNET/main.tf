resource "azurerm_subnet" "subnet" {
  for_each = var.subnets

  name                 = each.key
  resource_group_name  = var.rg_for_vnet
  virtual_network_name = var.vnet_for_subnet
  address_prefixes     = each.value.address_prefixes

  service_endpoints = try(each.value.service_endpoints, null)

  dynamic "delegation" {
    for_each = each.value.delegation != null ? [each.value.delegation] : []

    content {
      name = delegation.value.name

      service_delegation {
        name    = delegation.value.service_delegation.name
        actions = delegation.value.service_delegation.actions
      }
    }
  }
}
