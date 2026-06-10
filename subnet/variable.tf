variable "SUBNET_NAME" {
  type = string
  default = "prady-subnet1"
}

variable "SUBNET_BASTION_NAME" {
  type = string
  default = "AzureBastionSubnet"
}

variable "PIP_NAME" {
  type = string
  default = "prady-public-ip"
}

variable "resource_group_name" {}
variable "location" {}  
variable "vnet_name" {}
