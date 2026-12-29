module "rg" {
  source = "git::https://github.com/sharanjeetaulakh/terraform-azure-resource-group.git//modules/azurerm_resource_group?ref=main"

  rgs = var.rgs
}
# module "storage" {
#   source = "git::https://github.com/sharanjeetaulakh/terraform-azure-storage.git//modules/azure_storage?ref=main"

#   depends_on = [module.rg]

#   storage_accounts = var.storage_accounts
#   containers       = var.containers
#   blobs            = var.blobs
# }

module "postgresql" {
  source = "git::https://github.com/sharanjeetaulakh/terraform-azure-postgresql-flexible-server.git//modules/azurerm_postgresql?ref=main"

  depends_on = [module.rg]

  pgsql = var.pgsql
}

module "serviceplan" {
  source = "git::https://github.com/sharanjeetaulakh/terraform-azure-app-service-plan.git//modules/azurerm_plan_services?ref=main"

  depends_on = [module.rg]

  plan_services = var.plan_services
}

module "appservice" {
  source = "git::https://github.com/sharanjeetaulakh/terraform-azure-linux-app-service.git//modules/azurerm_linux_app_service?ref=main"

  depends_on = [module.rg]

  app_service     = var.app_service
  service_plan_id = module.serviceplan.service_plan_id
}

module "dashboard" {
  source = "git::https://github.com/sharanjeetaulakh/terraform-azure-linux-app-service.git//modules/azurerm_linux_app_service?ref=main"

  depends_on = [module.rg]

  app_service     = var.dashboard_app_service
  service_plan_id = module.serviceplan.service_plan_id
}