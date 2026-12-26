variable "rgs" {
  type = any
}
variable "pgsql" {
  type = any
}
variable "vnets" {}
variable "subnets" {}
variable "nsgs" {}
variable "nsg-asso" {}
variable "public_ips" {}
variable "nat_gateways" {}
variable "nat_public_ip_associations" {}
variable "nat_subnet_associations" {}
variable "nics" {
  description = "Azure Network Interface configurations"
  type        = any
}
variable "vms_linux" {
  description = "Linux virtual machine configurations"
  type        = any
}

variable "admin_password_linux" {
  description = "Linux VM administrator password"
  type        = string
  sensitive   = true
}