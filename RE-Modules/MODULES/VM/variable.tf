variable "linux_vms" {
  type = map(object({

    # -------- REQUIRED --------
    name                = string
    location            = string
    resource_group_name = string
    vm_size             = string
    network_interface_ids = optional(list(string))
    admin_username      = string

    # -------- AUTH --------
    admin_ssh_key       = optional(string)
    admin_password      = optional(string)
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
    zone              = optional(string)
    availability_set_id = optional(string)
    priority          = optional(string) # Regular / Spot
    eviction_policy   = optional(string)

    # -------- IDENTITY --------
    identity = optional(object({
      type         = string            # SystemAssigned / UserAssigned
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
