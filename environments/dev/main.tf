
module "resource_group" {
  source = "git::https://github.com/sharanjeetaulakh/terraform-azure-networking.git//modules/azurerm_resource_group?ref=main"

  rgs = var.rgs
}
module "postgresql" {
  source = "git::https://github.com/sharanjeetaulakh/terraform-azure-postgresql-flexible-server.git//modules/azurerm_postgresql?ref=main"

  pgsql = var.pgsql

  depends_on = [
    module.resource_group
  ]
}


