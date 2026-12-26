rgs = {
  dev = {
    name     = "rg-nextops-dev-01"
    location = "Canada Central"
  }
}

pgsql = {
  pgsql01 = {
    name                          = "nextops-psqlflexibleserver"
    resource_group_name           = "rg-nextops-dev-01"
    location                      = "Canada Central"
    version                       = "12"
    public_network_access_enabled = "false"
    administrator_login           = "psqladmin"
    administrator_password        = "H@llo12345"
    zone                          = "1"
    storage_mb                    = "32768"
    storage_tier                  = "P4"
   sku_name = "B_Standard_B8ms"
       firewall_rule_name = "AllowAzureServices"
  extension_configuration_name = "azure.extensions"
extensions                   = "PGCRYPTO"
  }
}

vnets = {
  vnet01 = {
    name                = "vnet-nextops-dev-01"
    location            = "Central India"
    resource_group_name = "rg-nextops-dev-001"
    address_space       = ["10.0.0.0/16"]
  }
}

# SUBNETS
subnets = {
  subnet01 = {
    name                 = "snet-web-dev-01"
    resource_group_name  = "rg-nextops-dev-001"
    virtual_network_name = "vnet-nextops-dev-01"
    address_prefixes     = ["10.0.1.0/24"]
  }

  subnet02 = {
    name                 = "snet-app-dev-01"
    resource_group_name  = "rg-nextops-dev-001"
    virtual_network_name = "vnet-nextops-dev-01"
    address_prefixes     = ["10.0.2.0/24"]
  }

  subnet03 = {
    name                 = "snet-db-dev-01"
    resource_group_name  = "rg-nextops-dev-001"
    virtual_network_name = "vnet-nextops-dev-01"
    address_prefixes     = ["10.0.3.0/24"]
  }
}