resource "azurerm_subnet" "subnet-prady" {
   name                 = var.SUBNET_NAME
  resource_group_name  = var.resource_group_name
  virtual_network_name = var.vnet_name
  address_prefixes     = ["10.10.1.0/24"]

  
}

resource "azurerm_subnet" "AzureBastionSubnet" {

  name                 = var.SUBNET_BASTION_NAME
  resource_group_name  = var.resource_group_name
  virtual_network_name = var.vnet_name
  address_prefixes     = ["10.10.2.0/24"]   
}

resource "azurerm_public_ip" "prady-public-ip" {
 
  name                = var.PIP_NAME
  resource_group_name = var.resource_group_name
  location            = var.location
  allocation_method   = "Static"
  sku                 = "Standard"
}