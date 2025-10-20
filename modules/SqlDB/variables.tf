variable "server_name" {}
variable "db_name" {}
variable "resource_group_name" {}
variable "location" {}
variable "admin_login" { default = "asahisqladmin" }
variable "sql_version" { default = "12.0" }
variable "admin_password" {}
variable "elastic_pool_name" {}
variable "elastic_pool_sku_name" {}
variable "elastic_pool_sku_tier" {}
variable "elastic_pool_capacity" {}
variable "elastic_pool_max_size_gb" {}
variable "elastic_pool_db_min_capacity" {}
variable "elastic_pool_db_max_capacity" {}
variable "minimum_tls_version" { default = "1.2" }
variable "public_network_access_enabled" { default = false }
variable "sql_connection_policy" { default = "Default" }
variable "zone_redundant" {}
variable "collation" { default = "SQL_Latin1_General_CP1_CI_AS" }
variable "read_scale" { default = false}
variable "pitr_retention_days" { default = "35" }
variable "interval_hours" { default = "12"}
variable "weekly_retention" {
  type        = string
  default     = "P1Y"
  description = "Weekly LTR retention (e.g., P1Y = 1 year)"
}

variable "monthly_retention" {
  type        = string
  default     = "P1Y"
  description = "Monthly LTR retention (e.g., P3Y = 3 years)"
}

variable "yearly_retention" {
  type        = string
  default     = "P1Y"
  description = "Yearly LTR retention (e.g., P5Y = 5 years)"
}

variable "week_of_year" {
  type        = number
  default     = 1
  description = "Week of the year for yearly backup retention"
}

variable "tags" {
  description = "Tags to associate with the resource group"
  type        = map(string)
  default     = {}
}