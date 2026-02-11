# -----------------------------
# NSG
# -----------------------------
resource "azurerm_network_security_group" "nsg" {
  for_each = var.network_security_groups

  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  tags                = try(each.value.tags, null)
}

# -----------------------------
# NSG Rules (FIXED)
# -----------------------------
resource "azurerm_network_security_rule" "nsr" {
  for_each = {
    for item in flatten([
      for nsg_key, nsg in var.network_security_groups : [
        for rule_key, rule in try(nsg.security_rules, {}) : {
          key     = "${nsg_key}.${rule_key}"
          nsg_key = nsg_key
          name    = rule_key
          rule    = rule
        }
      ]
    ]) :
    item.key => item
  }

  name                        = each.value.name
  priority                    = each.value.rule.priority
  direction                   = each.value.rule.direction
  access                      = each.value.rule.access
  protocol                    = each.value.rule.protocol

  resource_group_name         = azurerm_network_security_group.nsg[each.value.nsg_key].resource_group_name
  network_security_group_name = azurerm_network_security_group.nsg[each.value.nsg_key].name

  source_port_range            = try(each.value.rule.source_port_range, null)
  destination_port_range       = try(each.value.rule.destination_port_range, null)
  source_port_ranges           = try(each.value.rule.source_port_ranges, null)
  destination_port_ranges      = try(each.value.rule.destination_port_ranges, null)
  source_address_prefix        = try(each.value.rule.source_address_prefix, null)
  source_address_prefixes      = try(each.value.rule.source_address_prefixes, null)
  destination_address_prefix   = try(each.value.rule.destination_address_prefix, null)
  destination_address_prefixes = try(each.value.rule.destination_address_prefixes, null)
  description                  = try(each.value.rule.description, null)
}

# -----------------------------
# Subnet association
# -----------------------------
resource "azurerm_subnet_network_security_group_association" "subnet" {
  for_each = {
    for k, v in var.subnet_ids :
    k => v if contains(keys(var.network_security_groups), k)
  }

  subnet_id                 = each.value
  network_security_group_id = azurerm_network_security_group.nsg[each.key].id
}

# -----------------------------
# NIC association
# -----------------------------
resource "azurerm_network_interface_security_group_association" "nic" {
  for_each = {
    for k, v in var.nic_ids :
    k => v if contains(keys(var.network_security_groups), k)
  }

  network_interface_id      = each.value
  network_security_group_id = azurerm_network_security_group.nsg[each.key].id
}
