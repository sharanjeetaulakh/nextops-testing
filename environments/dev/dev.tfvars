
# ==========================================
# RESOURCE GROUP
# ==========================================

rgs = {
  dev = {
    name     = "rg-nextops-dev-001"
    location = "Central India"
  }
}

# ==========================================
# POSTGRESQL FLEXIBLE SERVER
# ==========================================

pgsql = {
  pgsql01 = {
    name                          = "nextops-psqlflexibleserver"
    resource_group_name           = "rg-nextops-dev-001"
    location                      = "Central India"
    version                       = "12"

    public_network_access_enabled = true

    administrator_login = "psqladmin"

    zone         = "1"
    storage_mb   = 32768
    storage_tier = "P4"
    sku_name     = "B_Standard_B8ms"

    firewall_rule_name           = "AllowAzureServices"
    extension_configuration_name = "azure.extensions"
    extensions                   = "PGCRYPTO"
  }
}

admin_password_postgresql = "devops@12345"

# ==========================================
# VIRTUAL NETWORK
# ==========================================

vnets = {
  vnet01 = {
    name                = "vnet-nextops-dev-01"
    location            = "Central India"
    resource_group_name = "rg-nextops-dev-001"
    address_space       = ["10.0.0.0/16"]
  }
}

# ==========================================
# SUBNETS
# ==========================================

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

# ==========================================
# NETWORK SECURITY GROUPS
# ==========================================

nsgs = {
  nsg01 = {
    name                = "nsg-web-dev-01"
    location            = "Central India"
    resource_group_name = "rg-nextops-dev-001"
  }

  nsg02 = {
    name                = "nsg-app-dev-01"
    location            = "Central India"
    resource_group_name = "rg-nextops-dev-001"
  }
}

# ==========================================
# PUBLIC IP ADDRESSES
# ==========================================

public_ips = {
  pip01 = {
    name                = "pip-nextops-dev-01"
    location            = "Central India"
    resource_group_name = "rg-nextops-dev-001"
    allocation_method   = "Static"
    sku                 = "Standard"
  }

  pip02 = {
    name                = "pip-nextops-vm-dev-01"
    location            = "Central India"
    resource_group_name = "rg-nextops-dev-001"
    allocation_method   = "Static"
    sku                 = "Standard"
  }
}

# ==========================================
# NAT GATEWAY
# ==========================================

nat_gateways = {
  nat01 = {
    name                = "nat-nextops-dev-01"
    location            = "Central India"
    resource_group_name = "rg-nextops-dev-001"
    sku_name            = "Standard"
  }
}

# ==========================================
# NSG ASSOCIATIONS
# ==========================================

nsg_associations = {
  association01 = {
    subnet_name          = "snet-web-dev-01"
    virtual_network_name = "vnet-nextops-dev-01"
    resource_group_name  = "rg-nextops-dev-001"
    nsg_name             = "nsg-web-dev-01"
  }

  association02 = {
    subnet_name          = "snet-app-dev-01"
    virtual_network_name = "vnet-nextops-dev-01"
    resource_group_name  = "rg-nextops-dev-001"
    nsg_name             = "nsg-app-dev-01"
  }
}

# ==========================================
# NAT PUBLIC IP ASSOCIATION
# ==========================================

nat_public_ip_associations = {
  association01 = {
    nat_gateway_name    = "nat-nextops-dev-01"
    public_ip_name      = "pip-nextops-dev-01"
    resource_group_name = "rg-nextops-dev-001"
  }
}

# ==========================================
# NAT SUBNET ASSOCIATIONS
# ==========================================

nat_subnet_associations = {
  association01 = {
    subnet_name          = "snet-web-dev-01"
    virtual_network_name = "vnet-nextops-dev-01"
    nat_gateway_name     = "nat-nextops-dev-01"
    resource_group_name  = "rg-nextops-dev-001"
  }

  association02 = {
    subnet_name          = "snet-app-dev-01"
    virtual_network_name = "vnet-nextops-dev-01"
    nat_gateway_name     = "nat-nextops-dev-01"
    resource_group_name  = "rg-nextops-dev-001"
  }
}

# ==========================================
# NETWORK INTERFACE
# ==========================================

nics = {
  nic01 = {
    name                          = "nic-nextops-dev-01"
    location                      = "Central India"
    resource_group_name           = "rg-nextops-dev-001"

    ip_configuration_name         = "internal"
    private_ip_address_allocation = "Dynamic"

    subnet_name          = "snet-app-dev-01"
    virtual_network_name = "vnet-nextops-dev-01"

    public_ip_name = "pip-nextops-vm-dev-01"
  }
}

# ==========================================
# LINUX VIRTUAL MACHINE
# ==========================================

vms_linux = {
  vm01 = {
    name                = "vm-nextops-dev-01"
    resource_group_name = "rg-nextops-dev-001"
    location            = "Central India"

    size = "Standard_D2s_v5"

    admin_username = "azureadmin"
    nic_name       = "nic-nextops-dev-01"

    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"

    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts"
    version   = "latest"
  }
}

# ==========================================
# VM ADMIN PASSWORD
# ==========================================

admin_password_linux = "h@llo12345"
