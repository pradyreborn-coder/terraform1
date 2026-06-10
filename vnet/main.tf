# Create a virtual network within the resource group
resource "azurerm_virtual_network" "vnet-prady" {
  name                = var.VNET_NAME       
  resource_group_name = azurerm_resource_group.rg-prady.name
  location            = azurerm_resource_group.rg-prady.location
  address_space       = ["10.10.0.0/16"]
}