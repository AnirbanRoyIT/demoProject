output "subnet_id" {
  value = azurerm_subnet.key-subnet.id
}

output "vnet_id" {
  value = azurerm_virtual_network.key-vnet.id
}