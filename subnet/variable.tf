variable "SUBNET_NAME" {
  type = string
  default = "prady-subnet2"
}

variable "SUBNET_BASTION_NAME" {
  type = string
  default = "AzureBastionSubnet"
}

variable "PIP_NAME" {
  type = string
  default = "prady-public-ip2"
}

variable "resource_group_name" {}
variable "location" {}  
variable "vnet_name" {}
