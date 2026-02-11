resource "azurerm_linux_virtual_machine" "vm" {
  for_each = var.linux_vms

  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  size                = each.value.vm_size

  network_interface_ids = each.value.network_interface_ids
  admin_username        = each.value.admin_username
  disable_password_authentication = try(each.value.disable_password_authentication, true)

  admin_password = try(each.value.admin_password, null)

  dynamic "admin_ssh_key" {
    for_each = try(each.value.admin_ssh_key, null) != null ? [1] : []
    content {
      username   = each.value.admin_username
      public_key = each.value.admin_ssh_key
    }
  }

  # -------- IMAGE --------
  source_image_id = try(each.value.source_image_id, null)

  dynamic "source_image_reference" {
    for_each = try(each.value.source_image_reference, null) != null ? [each.value.source_image_reference] : []
    content {
      publisher = source_image_reference.value.publisher
      offer     = source_image_reference.value.offer
      sku       = source_image_reference.value.sku
      version   = source_image_reference.value.version
    }
  }

  # -------- OS DISK --------
  os_disk {
    name                 = try(each.value.os_disk.name, "${each.value.name}-osdisk")
    caching              = try(each.value.os_disk.caching, "ReadWrite")
    storage_account_type = try(each.value.os_disk.storage_account_type, "Premium_LRS")
    disk_size_gb         = try(each.value.os_disk.disk_size_gb, null)
  }

  # -------- COMPUTE --------
  zone                = try(each.value.zone, null)
  availability_set_id = try(each.value.availability_set_id, null)
  priority            = try(each.value.priority, null)
  eviction_policy     = try(each.value.eviction_policy, null)

  # -------- IDENTITY --------
  dynamic "identity" {
    for_each = try(each.value.identity, null) != null ? [each.value.identity] : []
    content {
      type         = identity.value.type
      identity_ids = try(identity.value.identity_ids, null)
    }
  }

  # -------- BOOT --------
  custom_data = try(each.value.custom_data, null)

  dynamic "boot_diagnostics" {
    for_each = try(each.value.boot_diagnostics, null) != null ? [each.value.boot_diagnostics] : []
    content {
      storage_account_uri = try(boot_diagnostics.value.storage_account_uri, null)
    }
  }

  tags = try(each.value.tags, null)
}
