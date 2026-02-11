variable "bastions" {
  description = "Map of Azure Bastion hosts"
  type = map(object({

    # -------- REQUIRED --------
    name                = string
    location            = string
    resource_group_name = string

    subnet_id        = optional(string)
    public_ip_id     = optional(string)

    # -------- OPTIONAL --------
    sku                     = optional(string) # Basic / Standard
    copy_paste_enabled      = optional(bool)
    file_copy_enabled       = optional(bool)
    ip_connect_enabled      = optional(bool)
    scale_units             = optional(number)
    tunneling_enabled       = optional(bool)
    shareable_link_enabled  = optional(bool)
    tags                    = optional(map(string))
  }))
}
