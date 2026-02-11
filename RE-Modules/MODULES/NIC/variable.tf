variable "network_interfaces" {
  description = "Map of Network Interfaces to create"
  type = map(object({

    # -------- REQUIRED --------
    name                = string
    location            = string
    resource_group_name = string

    subnet_name    = string
    vnet_name      = string
    subnet_rg_name = string

    # -------- OPTIONAL --------
    dns_servers                   = optional(list(string))
    tags                          = optional(map(string))

    ip_configurations = list(object({
      name                          = string
      private_ip_address_allocation = string # Static / Dynamic
      private_ip_address            = optional(string)
      primary                       = optional(bool)
      public_ip_key                  = optional(string)
    }))
  }))
}

variable "public_ip_ids" {
  description = "Map of Public IP IDs"
  type        = map(string)
  default     = {}
}