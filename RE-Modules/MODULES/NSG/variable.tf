variable "network_security_groups" {
  description = "Map of Network Security Groups"
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string

    tags = optional(map(string))

    security_rules = optional(map(object({
      priority                   = number
      direction                  = string
      access                     = string
      protocol                   = string

      source_port_range          = optional(string)
      destination_port_range     = optional(string)
      source_port_ranges         = optional(list(string))
      destination_port_ranges    = optional(list(string))

      source_address_prefix      = optional(string)
      source_address_prefixes    = optional(list(string))
      destination_address_prefix = optional(string)
      destination_address_prefixes = optional(list(string))

      description = optional(string)
    })))
  }))
}

variable "subnet_ids" {
  description = "Subnet IDs keyed by NSG key"
  type        = map(string)
  default     = {}
}

variable "nic_ids" {
  description = "NIC IDs keyed by NSG key"
  type        = map(string)
  default     = {}
}
