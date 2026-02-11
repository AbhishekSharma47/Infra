output "vnet_names" {
  value = { for k, vnet in azurerm_virtual_network.vnet : k => vnet.name }
}

output "vnet_ids" {
  value = { for k, vnet in azurerm_virtual_network.vnet : k => vnet.id }
}

output "vnet_resource_groups" {
  value = { for k, vnet in azurerm_virtual_network.vnet : k => vnet.resource_group_name }
}
