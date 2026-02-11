output "bastion_ids" {
  description = "Map of Bastion IDs"
  value = {
    for k, v in azurerm_bastion_host.bash :
    k => v.id
  }
}
