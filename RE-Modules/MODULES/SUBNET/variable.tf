variable "rg_for_vnet" {
  type = string
}

variable "vnet_for_subnet" {
  type = string
}

variable "subnets" {
  type = map(object({
    address_prefixes = list(string)

    service_endpoints                             = optional(list(string))

    delegation = optional(object({
      name = string
      service_delegation = object({
        name    = string
        actions = list(string)
      })
    }))
  }))
}
