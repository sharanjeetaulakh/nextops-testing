rgs = {
  dev = {
    name     = "rg-nextops-dev-01"
    location = "Central India"
  }
}
# storage_accounts = {
#   storage01 = {
#     name                     = "stnextopsdev01"
#     resource_group_name      = "rg-nextops-dev-01"
#     location                 = "Central India"
#     account_tier             = "Standard"
#     account_replication_type = "LRS"
#   }
# }

# containers = {
#   container01 = {
#     name                  = "nextops-container-01"
#     storage_key           = "storage01"
#     container_access_type = "private"
#   }
# }

# blobs = {
#   blob01 = {
#     name          = "nextops-demo-01.txt"
#     container_key = "container01"
#     type          = "Block"
#     source        = "files/nextops-demo-01.txt"
#   }
# }
pgsql = {
  pgsql01 = {
    name                          = "nextops-psqlflexible-server"
    resource_group_name           = "rg-nextops-dev-01"
    location                      = "Central India"
    version                       = "12"
    public_network_access_enabled = "false"
    administrator_login           = "psqladmin"
    administrator_password        = "H@llo12345"
    zone                          = "1"
    storage_mb                    = "32768"
    storage_tier                  = "P4"
    sku_name                      = "B_Standard_B8ms"
    firewall_rule_name            = "AllowAzureServices"
    extension_configuration_name  = "azure.extensions"
    extensions                    = "PGCRYPTO"
  }
}

plan_services = {
  plan01 = {
    name                = "plan-nextops-dev-01"
    resource_group_name = "rg-nextops-dev-01"
    location            = "Central India"
    os_type             = "Linux"
    sku_name            = "B1"
  }


}
# Python API
app_service = {
  backend01 = {
    name                = "query-app-dev-01"
    resource_group_name = "rg-nextops-dev-01"
    location            = "Central India"

    python_version    = "3.12"
    node_version      = null
    app_command_line  = null
    use_32_bit_worker = false

    app_settings = {
      WEBSITE_RUN_FROM_PACKAGE = "1"
      APP_ENVIRONMENT          = "dev"
    }
  }
}

# Node.js Dashboard
dashboard_app_service = {
  dashboard01 = {
    name                = "dashboard-nextops-dev-01"
    resource_group_name = "rg-nextops-dev-01"
    location            = "Central India"

    python_version    = null
    node_version      = "24-lts"
    app_command_line  = "npm start"
    use_32_bit_worker = false

    app_settings = {
      WEBSITE_NODE_DEFAULT_VERSION   = "~24"
      SCM_DO_BUILD_DURING_DEPLOYMENT = "true"
      APP_ENVIRONMENT                = "dev"
    }
  }
}