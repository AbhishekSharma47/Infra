resource "azurerm_public_ip" "pip" {
  for_each = var.public_ips

  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name

  allocation_method = each.value.allocation_method
  sku               = each.value.sku

  sku_tier                = try(each.value.sku_tier, null)
  ip_version              = try(each.value.ip_version, null)
  domain_name_label       = try(each.value.domain_name_label, null)
  reverse_fqdn            = try(each.value.reverse_fqdn, null)
  zones                   = try(each.value.zones, null)
  idle_timeout_in_minutes = try(each.value.idle_timeout_in_minutes, null)
  tags                    = try(each.value.tags, null)
}
