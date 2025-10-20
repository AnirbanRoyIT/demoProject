resource "azurerm_log_analytics_workspace" "log_workspace" {
  name                = "loganalytics-core"
  location            = var.key_rg_location
  resource_group_name = var.key_resource_group_name
  sku                 = "PerGB2018"
  retention_in_days   = 30
  depends_on = [ module.resource_group ]
}

resource "azurerm_monitor_diagnostic_setting" "storage_diagnostic" {
  name               = "storage_diag"
  target_resource_id = module.storage_account.storage_account_id
  log_analytics_workspace_id = azurerm_log_analytics_workspace.log_workspace.id


      enabled_metric {
          category = "Transaction"
        }
  depends_on = [ module.storage_account, azurerm_log_analytics_workspace.log_workspace ]
}
resource "azurerm_monitor_diagnostic_setting" "blob_diagnostic" {
  name               = "blob_diag"
  target_resource_id = "${module.storage_account.storage_account_id}/blobServices/default"
  log_analytics_workspace_id = azurerm_log_analytics_workspace.log_workspace.id

  enabled_log {
    category_group = "allLogs"
  }
  enabled_metric {
       category = "Transaction"
    }
  depends_on = [ module.storage_account, azurerm_log_analytics_workspace.log_workspace ]
}
resource "azurerm_monitor_diagnostic_setting" "db_diagnostic" {
  name               = "sql_diag"
  target_resource_id = module.sql_database.sql_db_id
  log_analytics_workspace_id = azurerm_log_analytics_workspace.log_workspace.id

  enabled_metric {
    category = "Basic"
  }
    enabled_metric {
    category = "InstanceAndAppAdvanced"
  }
    enabled_metric {
    category = "WorkloadManagement"
  }
  enabled_log {
    category_group = "AllLogs"
  }
  depends_on = [ module.sql_database, azurerm_log_analytics_workspace.log_workspace ]
}