variable "bastion_host_name" {
  description = "prady-bastion"
  type        = string 
    default     = "prady-bastion2"   
}

variable "bastion_host_dns_name" {
  description = "prady-bastion-dns"
  type        = string 
    default     = "prady-bastion-dns"   
}

variable "resource_group_name" {}
variable "location" {}  
variable "AzureBastionSubnet_id" {}
variable "public_ip_address_id" {}
