resource "azurerm_storage_account" "key-storage" {
  name                     = var.storage_name
  resource_group_name      = var.resource_group_name
  location                 = var.location
  account_tier             = var.account_tier
  account_replication_type = var.replication_type
  access_tier = var.access_tier
  public_network_access_enabled = var.public_network_access_enabled
  min_tls_version = var.min_tls_version
  blob_properties {
    versioning_enabled = true
    delete_retention_policy {
      days = var.blob_retention_policy
    }
    container_delete_retention_policy {
      days = var.container_retention_policy
    }
    dynamic "cors_rule" {
      for_each = var.cors_rules
      content {
        allowed_origins     = cors_rule.value.allowed_origins
        allowed_methods     = cors_rule.value.allowed_methods
        allowed_headers     = cors_rule.value.allowed_headers
        exposed_headers     = cors_rule.value.exposed_headers
        max_age_in_seconds  = cors_rule.value.max_age_in_seconds
      }
    }
  }

}
resource "azurerm_storage_management_policy" "lycycle_management" {

  storage_account_id = azurerm_storage_account.key-storage.id
  rule {
    name = var.lifecycle_rules_name
    enabled = var.lifecycle_rules_enabled
    filters {
      blob_types = var.blob_types
    }
    actions {
      base_blob {
        tier_to_cold_after_days_since_modification_greater_than = var.tier_to_cold_after_days_since_modification_greater_than
        tier_to_cool_after_days_since_modification_greater_than = var.tier_to_cool_after_days_since_modification_greater_than
      }
    }
  }

}

resource "azurerm_storage_container" "files" {
  name                  = var.container_name
  storage_account_id    = azurerm_storage_account.key-storage.id
  container_access_type = var.container_access_type
  
}
