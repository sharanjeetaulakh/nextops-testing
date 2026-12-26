rgs = {
  dev = {
    name     = "rg-nextops-dev-001"
    location = "Canada Central"
  }
}

pgsql = {
  pgsql01 = {
    name                          = "nextops-psqlflexibleserver"
    resource_group_name           = "rg-nextops-dev-001"
    location                      = "Canada Central"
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