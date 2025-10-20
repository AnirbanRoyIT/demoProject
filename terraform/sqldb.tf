resource "random_password" "sql_admin" {
  length           = 16
  special          = true
  override_special = "!@#%^&*()-_=+"

}

data "azurerm_key_vault" "dbvault" {
  name                = "dbvaultkeyreply"
  resource_group_name = "keyvault-rg"
}
resource "azurerm_key_vault_secret" "sql_admin_password" {
  name         = "SqlAdminPassword"
  value        = random_password.sql_admin.result
  key_vault_id = data.azurerm_key_vault.dbvault.id
}

module "sql_database" {
  source                = "../modules/SqlDB"
  server_name         = "keyreplysqlserver123"
  db_name             = "keyreplydb"
  resource_group_name = var.key_resource_group_name
  location            = var.key_rg_location
  admin_login         = "sqladminuser"
  admin_password      = random_password.sql_admin.result
  zone_redundant      = false
  elastic_pool_name                = "keyreply-elasticpool"
  elastic_pool_max_size_gb = 50
  elastic_pool_sku_name = "StandardPool"
  elastic_pool_sku_tier = "Standard"
  elastic_pool_capacity = 50
  elastic_pool_db_max_capacity = 50
  elastic_pool_db_min_capacity = 50
  tags = {
    environment = "dev"
    owner       = "anirban"
    project     = "terraform-demo"
  }
  depends_on = [ module.resource_group ]
}




