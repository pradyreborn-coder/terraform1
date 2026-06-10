resource "azurerm_bastion_host" "prady-bastion" {

  name                = var.bastion_host_name
  resource_group_name = var.resource_group_name
  location            = var.location
  

  ip_configuration {
    name                 = "configuration"
    subnet_id            = var.AzureBastionSubnet_id
    public_ip_address_id = var.public_ip_address_id
  }
}