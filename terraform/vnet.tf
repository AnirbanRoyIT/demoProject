module "virtual_network" {
  source                = "../modules/VirtualNetwork"
  name                  = "private-vnet"
  address_space         = ["10.0.0.0/16"]
  resource_group_name       = var.key_resource_group_name
  location                  = var.key_rg_location
  subnet_name           = "private-subnet"
  subnet_prefixes       = ["10.0.1.0/24"]
  depends_on = [ module.resource_group ]
}
