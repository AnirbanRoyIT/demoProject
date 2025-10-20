module "storage_account" {
  source                = "../modules/StorageAccount"
  storage_name                  = "keyreplystorage123"
  resource_group_name       = var.key_resource_group_name
  location                  = var.key_rg_location
  container_name = "files"
  account_tier          = "Standard"
  replication_type      = "ZRS"
    cors_rules = [
    {
      allowed_origins     = [ "*" ]
      allowed_methods     = [ "OPTIONS", "PUT" ]
      allowed_headers     = [ "content-type", "x-ms-*" ]
      exposed_headers     = [ "content-type", "x-ms-*" ]
      max_age_in_seconds  = 86400
    }
  ]
lifecycle_rules_name = "my_blob_lifecycle_rule"
lifecycle_rules_enabled = true
blob_types = ["blockBlob"]
  depends_on = [ module.resource_group ]
}
