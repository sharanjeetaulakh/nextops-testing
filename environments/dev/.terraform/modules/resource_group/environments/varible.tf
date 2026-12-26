variable "vnets" {}
variable "subnets" {}

variable "nsgs" {}
variable "nsg-asso" {}
variable "pips" {}
variable "nat_public_ip_associations" {}

variable "nat_subnet_associations" {}

variable "nics" {
  description = "Azure Network Interface configurations"
  type        = any
}


