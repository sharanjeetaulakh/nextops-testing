module "rg" {
  source = "git::https://github.com/sharanjeetaulakh/terraform-azure-resource-group.git//modules/azurerm_resource_group?ref=main"
  rgs    = var.rgs
}
module "postgresql" {
  depends_on = [module.rg]
  source     = "git::https://github.com/sharanjeetaulakh/terraform-azure-postgresql-flexible-server.git//modules/azurerm_postgresql?ref=main"
  pgsql      = var.pgsql
}
