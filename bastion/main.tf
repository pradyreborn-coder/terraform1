resource "bastion_host" "prady-bastion" {
  name                = var.bastion_host_name
  resource_group_name = azurerm_resource_group.rg-prady.name
  location            = azurerm_resource_group.rg-prady.location
  dns_name            = var.bastion_host_dns_name

  ip_configuration {
    name                 = "configuration"
    subnet_id            = azurerm_subnet.prady-subnet-bastion.id
    public_ip_address_id = azurerm_public_ip.prady-public-ip.id
  }
}