resource "azurerm_virtual_network" "key-vnet" {
  name                = var.name
  address_space       = var.address_space
  location            = var.location
  resource_group_name = var.resource_group_name
}

resource "azurerm_subnet" "key-subnet" {
  name                                      = var.subnet_name
  resource_group_name                       = var.resource_group_name
  virtual_network_name                      = azurerm_virtual_network.key-vnet.name
  address_prefixes                          = var.subnet_prefixes

}