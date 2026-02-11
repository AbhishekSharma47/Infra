variable "mssql_databases" {
  description = "Map of MSSQL Databases to create"
  type = map(object({

    # -------- REQUIRED --------
    name                = string
    server_name         = string
    server_rg_name      = string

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
