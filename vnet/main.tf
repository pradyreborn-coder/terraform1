# Create a virtual network within the resource group
resource "azurerm_virtual_network" "vnet-prady" {

  name                = var.VNET_NAME       
  resource_group_name = var.resource_group_name
  location            = var.location
  address_space       = ["10.10.0.0/16"]
}