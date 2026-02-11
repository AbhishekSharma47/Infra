# -----------------------------
# Fetch Subnet ID using data
# -----------------------------
data "azurerm_subnet" "subnet" {
  for_each = var.network_interfaces

  name                 = each.value.subnet_name
  virtual_network_name = each.value.vnet_name
  resource_group_name  = each.value.subnet_rg_name
}

# -----------------------------
# Network Interface
# -----------------------------
resource "azurerm_network_interface" "nic" {
  for_each = var.network_interfaces

  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name

  dns_servers                   = try(each.value.dns_servers, null)
  tags                          = try(each.value.tags, null)

  dynamic "ip_configuration" {
    for_each = each.value.ip_configurations

    content {
      name                          = ip_configuration.value.name
      subnet_id                     = data.azurerm_subnet.subnet[each.key].id
      private_ip_address_allocation = ip_configuration.value.private_ip_address_allocation
      private_ip_address            = try(ip_configuration.value.private_ip_address, null)
      primary                       = try(ip_configuration.value.primary, null)
      public_ip_address_id = (
      try(ip_configuration.value.public_ip_key, null) != null
      ? var.public_ip_ids[ip_configuration.value.public_ip_key]
      : null
    )
    }
  }
}
