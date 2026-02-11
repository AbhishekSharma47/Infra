data "azurerm_mssql_server" "sqldbsrv" {
  for_each = var.mssql_databases

  name                = each.value.server_name
  resource_group_name = each.value.server_rg_name
}

resource "azurerm_mssql_database" "sqldb" {
  for_each = var.mssql_databases

  name      = each.value.name
  server_id = data.azurerm_mssql_server.sqldbsrv[each.key].id

  collation      = try(each.value.collation, null)
  max_size_gb    = try(each.value.max_size_gb, null)
  sku_name       = try(each.value.sku_name, null)
  zone_redundant = try(each.value.zone_redundant, null)
  read_scale     = try(each.value.read_scale, null)
  license_type   = try(each.value.license_type, null)
  tags           = try(each.value.tags, null)

  dynamic "short_term_retention_policy" {
    for_each = each.value.short_term_retention_policy != null ? [each.value.short_term_retention_policy] : []

    content {
      retention_days = short_term_retention_policy.value.retention_days
    }
  }

  dynamic "long_term_retention_policy" {
    for_each = each.value.long_term_retention_policy != null ? [each.value.long_term_retention_policy] : []

    content {
      weekly_retention  = try(long_term_retention_policy.value.weekly_retention, null)
      monthly_retention = try(long_term_retention_policy.value.monthly_retention, null)
      yearly_retention  = try(long_term_retention_policy.value.yearly_retention, null)
      week_of_year      = try(long_term_retention_policy.value.week_of_year, null)
    }
  }
}
