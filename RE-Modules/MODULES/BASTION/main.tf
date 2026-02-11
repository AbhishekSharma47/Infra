resource "azurerm_bastion_host" "bash" {
  for_each = var.bastions

  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  sku                 = try(each.value.sku, "Standard")

  copy_paste_enabled     = try(each.value.copy_paste_enabled, true)
  file_copy_enabled      = try(each.value.file_copy_enabled, false)
  ip_connect_enabled     = try(each.value.ip_connect_enabled, false)
  scale_units            = try(each.value.scale_units, 2)
  tunneling_enabled      = try(each.value.tunneling_enabled, false)
  shareable_link_enabled = try(each.value.shareable_link_enabled, false)

  ip_configuration {
    name                 = "bastion-ipconfig"
    subnet_id            = each.value.subnet_id
    public_ip_address_id = each.value.public_ip_id
  }

  tags = try(each.value.tags, null)
}
