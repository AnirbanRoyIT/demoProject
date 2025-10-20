module "private_networking_storage" {
  source              = "../modules/PrivateNetwork"
  dns_name	      = "privatelink.blob.core.windows.net"
  resource            = "blob"
  location            = var.key_rg_location
  resource_group      = var.key_resource_group_name
  vnet_id             = module.virtual_network.vnet_id
  subnet_id           = module.virtual_network.subnet_id
  resource_id         = module.storage_account.storage_account_id
  depends_on = [ module.virtual_network, module.storage_account ]
}

module "private_networking_sqldb" {
  source              = "../modules/PrivateNetwork"
  dns_name	      = "privatelink.database.windows.net"
  resource            = "sqlserver"
  location            = var.key_rg_location
  resource_group      = var.key_resource_group_name
  vnet_id             = module.virtual_network.vnet_id
  subnet_id           = module.virtual_network.subnet_id
  resource_id         = module.sql_database.sql_server_id
  depends_on = [ module.virtual_network, module.sql_database ]
}