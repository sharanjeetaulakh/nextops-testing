
variable "rgs" {
  type = any
}

variable "vnets" {
  type = any
}

variable "subnets" {
  type = any
}

variable "nsgs" {
  type = any
}
variable "nsg_associations" {
  type = any
}

variable "public_ips" {
  type = any
}

variable "nat_gateways" {
  type = any
}

variable "nat_public_ip_associations" {
  type = any
}

variable "nat_subnet_associations" {
  type = any
}

variable "nics" {
  type = any
}

variable "pgsql" {
  type      = any
  sensitive = true
}

variable "vms-linux" {
  type = any
}

variable "admin_password_linux" {
  type      = string
  sensitive = true
}
variable "admin_password_postgresql" {
  description = "PostgreSQL administrator password"
  type        = string
  sensitive   = true
}