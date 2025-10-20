variable "storage_name" {}
variable "resource_group_name" {}
variable "location" {}
variable "account_tier" { default = "Standard" }
variable "replication_type" { default = "LRS" }
variable "access_tier" { default = "Hot"}
variable "public_network_access_enabled" { default = false }
variable "min_tls_version" { default = "TLS1_2" }
variable "blob_retention_policy" { default = 30 }
variable "container_retention_policy" { default = 30 }
variable "container_name" {}
variable "container_access_type" {default = "blob"}
variable "cors_rules" {
  description = "List of CORS rules for the storage account."
  type = list(object({
    allowed_origins     = list(string) #ex: [ "*" ]
    allowed_methods     = list(string) #ex: [ "OPTIONS", "PUT" ]
    allowed_headers     = list(string) #ex: [ "content-type", "x-ms-*" ]
    exposed_headers     = list(string) #ex: [ "content-type", "x-ms-*" ]
    max_age_in_seconds  = number #ex: 86400
  }))
}

variable "lifecycle_rules_name" { }
variable "lifecycle_rules_enabled" {default = true }
variable "blob_types" { type = set(string) } #ex: blockBlob, appendBlobs
variable "tier_to_cold_after_days_since_modification_greater_than" { default = 90}
variable "tier_to_cool_after_days_since_modification_greater_than" { default = 180 }
