resource "azurerm_resource_group" "RG" {
  for_each = var.resource_groups

  name       = each.value.name
  location   = each.value.location
  tags       = lookup(each.value, "tags", null)
  managed_by = lookup(each.value, "managed_by", null)
}
