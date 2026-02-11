variable "resource_groups" {
  description = "Resource groups to create in this environment"
  type = map(object({
    name       = string
    location   = string
    tags       = optional(map(string))
    managed_by = optional(string)
  }))
}


variable "virtual_networks" {
  description = "Map of VNets to create"
  type = map(object({
    # Required
    name                = string
    location            = string
    resource_group_name = string
    address_space       = list(string)

    # Optional attributes
    dns_servers             = optional(list(string))
    flow_timeout_in_minutes = optional(number)
    bgp_community           = optional(string)
    tags                    = optional(map(string))
  }))
}

variable "rg_for_vnet" {
  type = string
}

variable "vnet_for_subnet" {
  type = string
}

variable "subnets" {
  description = "Subnet configuration passed to subnet module"
  type = map(object({
    address_prefixes = list(string)

    service_endpoints                             = optional(list(string))
    private_endpoint_network_policies_enabled     = optional(bool)
    private_link_service_network_policies_enabled = optional(bool)

    delegation = optional(object({
      name = string
      service_delegation = object({
        name    = string
        actions = list(string)
      })
    }))
  }))
}

variable "mssql_servers" {
  description = "Map of MSSQL Servers to create"
  type = map(object({

    # -------- REQUIRED --------
    name                = string
    resource_group_name = string
    location            = string
    version             = string
    administrator_login = string

    # -------- OPTIONAL --------
    administrator_login_password         = optional(string)
    minimum_tls_version                  = optional(string)
    public_network_access_enabled        = optional(bool)
    outbound_network_restriction_enabled = optional(bool)
    connection_policy                    = optional(string)
    tags                                 = optional(map(string))

    azuread_administrator = optional(object({
      login_username = string
      object_id      = string
      tenant_id      = string
    }))

    identity = optional(object({
      type         = string
      identity_ids = optional(list(string))
    }))
  }))
}

variable "mssql_databases" {
  description = "Map of MSSQL Databases to create"
  type = map(object({

    # -------- REQUIRED --------
    name           = string
    server_name    = string
    server_rg_name = string

    # -------- OPTIONAL --------
    collation      = optional(string)
    max_size_gb    = optional(number)
    sku_name       = optional(string)
    zone_redundant = optional(bool)
    read_scale     = optional(bool)
    license_type   = optional(string)
    tags           = optional(map(string))

    short_term_retention_policy = optional(object({
      retention_days = number
    }))

    long_term_retention_policy = optional(object({
      weekly_retention  = optional(string)
      monthly_retention = optional(string)
      yearly_retention  = optional(string)
      week_of_year      = optional(number)
    }))
  }))
}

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
    sku_tier                = optional(string)
    ip_version              = optional(string) # IPv4 / IPv6
    domain_name_label       = optional(string)
    reverse_fqdn            = optional(string)
    zones                   = optional(list(string))
    idle_timeout_in_minutes = optional(number)
    tags                    = optional(map(string))
  }))
}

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
    dns_servers = optional(list(string))
    tags        = optional(map(string))

    ip_configurations = list(object({
      name                          = string
      private_ip_address_allocation = string # Static / Dynamic
      private_ip_address            = optional(string)
      primary                       = optional(bool)
      public_ip_key                 = optional(string)
    }))
  }))
}

# variable "public_ip_ids" {
#   description = "Map of Public IP IDs from PIP module"
#   type        = map(string)
# }


variable "network_security_groups" {
  description = "Map of Network Security Groups"
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string

    tags = optional(map(string))

    security_rules = optional(map(object({
      priority  = number
      direction = string
      access    = string
      protocol  = string

      source_port_range       = optional(string)
      destination_port_range  = optional(string)
      source_port_ranges      = optional(list(string))
      destination_port_ranges = optional(list(string))

      source_address_prefix        = optional(string)
      source_address_prefixes      = optional(list(string))
      destination_address_prefix   = optional(string)
      destination_address_prefixes = optional(list(string))

      description = optional(string)
    })))
  }))
}

# variable "subnet_ids" {
#   description = "Subnet IDs keyed by NSG key"
#   type        = map(string)
#   default     = {}
# }

# variable "nic_ids" {
#   description = "NIC IDs keyed by NSG key"
#   type        = map(string)
#   default     = {}
# }

variable "bastions" {
  description = "Map of Azure Bastion hosts"
  type = map(object({

    # -------- REQUIRED --------
    name                = string
    location            = string
    resource_group_name = string

    subnet_id    = optional(string)
    public_ip_id = optional(string)

    # -------- OPTIONAL --------
    sku                    = optional(string) # Basic / Standard
    copy_paste_enabled     = optional(bool)
    file_copy_enabled      = optional(bool)
    ip_connect_enabled     = optional(bool)
    scale_units            = optional(number)
    tunneling_enabled      = optional(bool)
    shareable_link_enabled = optional(bool)
    tags                   = optional(map(string))
  }))
}

variable "linux_vms" {
  type = map(object({

    # -------- REQUIRED --------
    name                  = string
    location              = string
    resource_group_name   = string
    vm_size               = string
    network_interface_ids = optional(list(string))
    admin_username        = string

    # -------- AUTH --------
    admin_ssh_key                   = optional(string)
    admin_password                  = optional(string)
    disable_password_authentication = optional(bool, true)

    # -------- IMAGE --------
    source_image_id = optional(string)

    source_image_reference = optional(object({
      publisher = string
      offer     = string
      sku       = string
      version   = string
    }))

    # -------- OS DISK --------
    os_disk = optional(object({
      name                 = optional(string)
      disk_size_gb         = optional(number)
      caching              = optional(string)
      storage_account_type = optional(string)
    }))

    # -------- COMPUTE --------
    zone                = optional(string)
    availability_set_id = optional(string)
    priority            = optional(string) # Regular / Spot
    eviction_policy     = optional(string)

    # -------- IDENTITY --------
    identity = optional(object({
      type         = string # SystemAssigned / UserAssigned
      identity_ids = optional(list(string))
    }))

    # -------- BOOT / INIT --------
    custom_data = optional(string)
    boot_diagnostics = optional(object({
      storage_account_uri = optional(string)
    }))

    # -------- TAGS --------
    tags = optional(map(string))
  }))
}

