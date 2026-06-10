# Create a resource group
resource "azurerm_resource_group" "rg-prady" {
  name     = var.RG_NAME
  location = var.RG_LOCATION
}