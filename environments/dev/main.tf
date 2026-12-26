module "rg" {
  source = "git::https://github.com/sharanjeetaulakh/terraform-azure-resource-group.git//modules/azurerm_resource_group?ref=main"
  rgs    = var.rgs
}
module "postgresql" {
 depends_on = [module.rg]
source = "git::https://github.com/sharanjeetaulakh/terraform-azure-postgresql-flexible-server.git//modules/azurerm_postgresql?ref=main"
  pgsql  = var.pgsql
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