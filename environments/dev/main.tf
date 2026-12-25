module "rg" {
  source = "git::https://github.com/sharanjeetaulakh/terraform-azure-resource-group.git//modules/azurerm_resource_group?ref=main"
  rgs    = var.rgs
}
module "postgresql" {
  source = "git::https://github.com/sharanjeetaulakh/terraform-azure-postgresql-flexible-server.git//modules/azurerm_postgresql?ref=main"

  depends_on = [module.rg]

  pgsql = var.pgsql
}

module "linux_vm" {
  depends_on = [module.nic]

  source = "git::https://github.com/sharanjeetaulakh/terraform-azure-linux-vm.git?ref=main"

  vms-linux            = var.vms-linux
  admin_password_linux = var.admin_password_linux
}