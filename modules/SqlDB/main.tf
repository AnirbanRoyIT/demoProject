resource "azurerm_mssql_server" "key-server" {
  name                          = var.server_name
  resource_group_name           = var.resource_group_name
  location                      = var.location
  version                       = var.sql_version
  administrator_login           = var.admin_login
  administrator_login_password  = var.admin_password
  minimum_tls_version           = var.minimum_tls_version
  public_network_access_enabled = var.public_network_access_enabled
  connection_policy             = var.sql_connection_policy

  tags                          = var.tags
  lifecycle {
    ignore_changes = [ administrator_login_password, azuread_administrator ]
  }
}
resource "azurerm_mssql_elasticpool" "key-sql-pool" {
  name                = var.elastic_pool_name
  location            = var.location
  resource_group_name = var.resource_group_name
  server_name         = azurerm_mssql_server.key-server.name
  max_size_gb = var.elastic_pool_max_size_gb

  sku {
    name     = var.elastic_pool_sku_name
    tier     = var.elastic_pool_sku_tier
    capacity = var.elastic_pool_capacity
  }
  per_database_settings {
    min_capacity = var.elastic_pool_db_max_capacity
    max_capacity = var.elastic_pool_db_min_capacity
  }

}

resource "azurerm_mssql_database" "key-db" {
  name           = var.db_name
  server_id      = azurerm_mssql_server.key-server.id
  elastic_pool_id = azurerm_mssql_elasticpool.key-sql-pool.id
  zone_redundant = var.zone_redundant
  collation      = var.collation
  read_scale = var.read_scale
    short_term_retention_policy {
    retention_days = var.pitr_retention_days
    backup_interval_in_hours = var.interval_hours
  }
  long_term_retention_policy {
    weekly_retention = var.weekly_retention
    monthly_retention = var.monthly_retention
    yearly_retention = var.yearly_retention
    week_of_year = var.week_of_year
    
  }
  tags           = var.tags
}
