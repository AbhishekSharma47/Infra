variable "public_ips" {
  description = "Map of Public IPs to create"
  type = map(object({

    # -------- REQUIRED --------
    name                = string
    location            = string
    resource_group_name = string
    allocation_method   = string # Static / Dynamic
    sku                 = string # Standard / Basic

    # -------- OPTIONAL --------
    sku_tier           = optional(string)
    ip_version         = optional(string) # IPv4 / IPv6
    domain_name_label  = optional(string)
    reverse_fqdn       = optional(string)
    zones              = optional(list(string))
    idle_timeout_in_minutes = optional(number)
    tags               = optional(map(string))
  }))
}
