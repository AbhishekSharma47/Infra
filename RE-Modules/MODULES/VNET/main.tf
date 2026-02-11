resource "azurerm_virtual_network" "vnet" {
  for_each = var.virtual_networks

  # Required
  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  address_space       = each.value.address_space

  # Optional attributes
  dns_servers            = lookup(each.value, "dns_servers", null)
  flow_timeout_in_minutes = lookup(each.value, "flow_timeout_in_minutes", null)
  bgp_community           = lookup(each.value, "bgp_community", null)
  tags                    = lookup(each.value, "tags", null)

}
