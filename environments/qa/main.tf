module "rg" {
  source = "git::https://github.com/sharanjeetaulakh/terraform-azure-resource-group.git//modules/azurerm_resource_group?ref=main"
  rgs    = var.rgs
}
module "postgresql" {
  depends_on = [module.rg]
  source     = "git::https://github.com/sharanjeetaulakh/terraform-azure-postgresql-flexible-server.git//modules/azurerm_postgresql?ref=main"
  pgsql      = var.pgsql
}
module "vnet" {
  depends_on = [module.rg]

  source = "git::https://github.com/sharanjeetaulakh/terraform-azure-networking.git//modules/azurerm_vnet?ref=main"

  vnets = var.vnets
}

module "subnet" {
  depends_on = [module.vnet]

  source = "git::https://github.com/sharanjeetaulakh/terraform-azure-networking.git//modules/azurerm_subnet?ref=main"

  subnets = var.subnets
}
module "nsg" {
  depends_on = [module.rg]
  source     = "git::https://github.com/sharanjeetaulakh/terraform-azure-networking.git//modules/azurerm_nsg"
  nsgs       = var.nsgs
}
module "nsg_association" {
  depends_on = [module.subnet, module.nsg]

  source = "git::https://github.com/sharanjeetaulakh/terraform-azure-networking.git//modules/azurerm_nsg_asso"

  nsg_associations = {
    association01 = {
      subnet_id = data.azurerm_subnet.subnet["association01"].id

      network_security_group_id = data.azurerm_network_security_group.nsg["association01"].id
    }
  }
}

module "public_ip" {
  depends_on = [module.rg]
  source     = "git::https://github.com/sharanjeetaulakh/terraform-azure-networking.git//modules/azurerm_pip"
  public_ips = var.public_ips
}

module "nat_gateway" {
  depends_on   = [module.rg]
  source       = "git::https://github.com/sharanjeetaulakh/terraform-azure-networking.git//modules/azurerm_nat_gateway"
  nat_gateways = var.nat_gateways
}
module "nat_association" {
  depends_on = [
    module.nat_gateway,
    module.public_ip,
    module.subnet
  ]

  source = "git::https://github.com/sharanjeetaulakh/terraform-azure-networking.git//modules/azurerm_nat_association?ref=main"

  nat_public_ip_associations = var.nat_public_ip_associations
  nat_subnet_associations    = var.nat_subnet_associations
}
module "nic" {
  depends_on = [
    module.subnet,
    module.public_ip
  ]

  source = "git::https://github.com/sharanjeetaulakh/terraform-azure-networking.git//modules/azurerm_nic?ref=main"

  nics = {
    nic01 = {
      name                          = var.nics.nic01.name
      location                      = var.nics.nic01.location
      resource_group_name           = var.nics.nic01.resource_group_name
      ip_configuration_name         = var.nics.nic01.ip_configuration_name
      subnet_id                     = data.azurerm_subnet.nic_subnet["nic01"].id
      private_ip_address_allocation = var.nics.nic01.private_ip_address_allocation
      public_ip_address_id          = data.azurerm_public_ip.nic_public_ip["nic01"].id
    }
  }
}
module "linux_vm" {
  depends_on = [module.nic]

source = "git::https://github.com/sharanjeetaulakh/terraform-azure-linux-vm.git//modules?ref=main"
  vms_linux            = var.vms_linux
  admin_password_linux = var.admin_password_linux
}