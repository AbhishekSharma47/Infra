variable "virtual_networks" {
  description = "Map of VNets to create"
  type = map(object({
    # Required
    name                = string
    location            = string
    resource_group_name = string
    address_space       = list(string)

    # Optional attributes
    dns_servers            = optional(list(string))
    flow_timeout_in_minutes = optional(number)
    bgp_community           = optional(string)
    tags                    = optional(map(string))
  }))
}
