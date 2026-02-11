variable "resource_groups" {
  description = "Map of resource groups to be created"
  type = map(object({
    name       = string
    location   = string
    tags       = optional(map(string))
    managed_by = optional(string)
  }))
}
