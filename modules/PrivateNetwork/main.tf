resource "azurerm_private_dns_zone" "private_dns" {
  name                = var.dns_name
  resource_group_name = var.resource_group
}

resource "azurerm_private_dns_zone_virtual_network_link" "dns_link" {
  name                  = "${var.resource}-link"
  resource_group_name   = var.resource_group
  private_dns_zone_name = azurerm_private_dns_zone.private_dns.name
  virtual_network_id    = var.vnet_id
  registration_enabled  = false
}


resource "azurerm_private_endpoint" "key-endpoint" {
  name                = "${var.resource}-pe"
  location            = var.location
  resource_group_name = var.resource_group
  subnet_id           = var.subnet_id

  private_service_connection {
    name                           = "${var.resource}-conn"
    private_connection_resource_id = var.resource_id
    subresource_names              = ["${var.resource}"]
    is_manual_connection           = false
  }

  private_dns_zone_group {
    name                 = "${var.resource}-zone-group"
    private_dns_zone_ids = [azurerm_private_dns_zone.private_dns.id]
  }
}

