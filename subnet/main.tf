resource "azurerm_subnet" "subnet-prady" {
  name                 = var.SUBNET_NAME
  resource_group_name  = azurerm_resource_group.rg-prady.name
  virtual_network_name = azurerm_virtual_network.vnet-prady.name
  address_prefixes     = ["10.10.1.0/24"]

  
}

resource "azurerm_subnet" "prady-subnet-bastion" {
  name                 = var.SUBNET_BASTION_NAME
  resource_group_name  = azurerm_resource_group.rg-prady.name
  virtual_network_name = azurerm_virtual_network.vnet-prady.name
  address_prefixes     = ["10.10.2.0/24"]   
}

resource "azurerm_public_ip" "prady-public-ip" {
  name                = var.PIP_NAME
  resource_group_name = azurerm_resource_group.rg-prady.name
  location            = azurerm_resource_group.rg-prady.location
  allocation_method   = "dynamic"
  sku                 = "Standard"
}