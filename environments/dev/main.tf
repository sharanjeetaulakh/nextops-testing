module "rg" {
  source = "git::https://github.com/sharanjeetaulakh/terraform-azure-resource-group.git//modules/azurerm_resource_group?ref=main"
  rgs    = var.rgs
}
module "postgresql" {
  source = "../../modules/azurerm_postgresql"
  pgsql  = var.pgsql
}