# We strongly recommend using the required_providers block to set the
# Azure Provider source and version being used
terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "=4.76.0"
    }
  }
}

# Configure the Microsoft Azure Provider
provider "azurerm" {
  resource_provider_registrations = "none" # This is only required when the User, Service Principal, or Identity running Terraform lacks the permissions to register Azure Resource Providers.
  features {}
}

module "rg" {
  source = "./RG"
}

module "vnet" {
  source = "./vnet"

    resource_group_name = module.rg.rg_name
  location            = module.rg.location
}

module "subnet" {
  source = "./subnet"
  resource_group_name = module.rg.rg_name
  location            = module.rg.location
  vnet_name           = module.vnet.vnet_name
}

module "nsg" {
  source = "./NSG"
  resource_group_name = module.rg.rg_name
  location            = module.rg.location
}

module "vm" {
  source = "./VM"
  resource_group_name = module.rg.rg_name
  location            = module.rg.location
  subnet_id           = module.subnet.subnet_id   
}

module "bastion" {
  source = "./bastion"
  resource_group_name = module.rg.rg_name
  location            = module.rg.location
  AzureBastionSubnet_id = module.subnet.AzureBastionSubnet_id
  public_ip_address_id = module.subnet.public_ip_address_id
}

module "vnetpeering" {
  source = "./vnetpeering"
}