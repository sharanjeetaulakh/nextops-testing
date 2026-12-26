
module "resource_group" {
  source = "git::https://github.com/sharanjeetaulakh/terraform-azure-networking.git//modules/azurerm_resource_group?ref=main"

  rgs = var.rgs
}

module "postgresql" {
  source = "git::https://github.com/sharanjeetaulakh/terraform-azure-networking.git//modules/azurerm_postgresql?ref=main"

  pgsql = var.pgsql

  depends_on = [
    module.resource_group
  ]
}

module "vnet" {
  source = "git::https://github.com/sharanjeetaulakh/terraform-azure-networking.git//modules/azurerm_vnet?ref=main"

  vnets = var.vnets

  depends_on = [
    module.resource_group
  ]
}

module "subnet" {
  source = "git::https://github.com/sharanjeetaulakh/terraform-azure-networking.git//modules/azurerm_subnet?ref=main"

  subnets = var.subnets

  depends_on = [
    module.vnet
  ]
}

module "nsg" {
  source = "git::https://github.com/sharanjeetaulakh/terraform-azure-networking.git//modules/azurerm_nsg?ref=main"

  nsgs = var.nsgs

  depends_on = [
    module.resource_group
  ]
}

module "public_ip" {
  source = "git::https://github.com/sharanjeetaulakh/terraform-azure-networking.git//modules/azurerm_pip?ref=main"

  public_ips = var.public_ips

  depends_on = [
    module.resource_group
  ]
}

module "nat_gateway" {
  source = "git::https://github.com/sharanjeetaulakh/terraform-azure-networking.git//modules/azurerm_nat_gateway?ref=main"

  nat_gateways = var.nat_gateways

  depends_on = [
    module.resource_group
  ]
}

module "nsg_association" {
  source = "git::https://github.com/sharanjeetaulakh/terraform-azure-networking.git//modules/azurerm_nsg_asso?ref=main"

  nsg_associations = var.nsg_associations

  depends_on = [
    module.subnet,
    module.nsg
  ]
}

module "nat_association" {
  source = "git::https://github.com/sharanjeetaulakh/terraform-azure-networking.git//modules/azurerm_nat_association?ref=main"

  nat_public_ip_associations = var.nat_public_ip_associations
  nat_subnet_associations    = var.nat_subnet_associations

  depends_on = [
    module.nat_gateway,
    module.public_ip,
    module.subnet
  ]
}

module "nic" {
  source = "git::https://github.com/sharanjeetaulakh/terraform-azure-networking.git//modules/azurerm_nic?ref=main"

  nics = var.nics

  depends_on = [
    module.subnet,
    module.public_ip
  ]
}

module "linux_vm" {
  source = "git::https://github.com/sharanjeetaulakh/terraform-azure-networking.git//modules/azurerm_linux_vm?ref=main"

  vms_linux = var.vms_linux

  depends_on = [
    module.nic
  ]
}
