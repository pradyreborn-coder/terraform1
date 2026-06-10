output "subnet_id" {
  value = azurerm_subnet.subnet-prady.id
}

output "AzureBastionSubnet_id" {
  value = azurerm_subnet.AzureBastionSubnet.id
}

output "public_ip_address_id" {
  value = azurerm_public_ip.prady-public-ip.id
}