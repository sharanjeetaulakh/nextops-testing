module "rg" {
  source = "git::https://github.com/sharanjeetaulakh/terraform-azure-resource-group.git//modules/azurerm_resource_group?ref=main"

  rgs = var.rgs
}
# 


module "vnet" {
  source = "git::https://github.com/sharanjeetaulakh/terraform-azure-networking.git//modules/azurerm_vnet?ref=main"

  depends_on = [module.rg]
  vnets      = var.vnets
}

module "subnet" {
  source = "git::https://github.com/sharanjeetaulakh/terraform-azure-networking.git//modules/azurerm_subnet?ref=main"

  depends_on = [module.vnet]
  subnets    = var.subnets
}

module "nsg" {
  source = "git::https://github.com/sharanjeetaulakh/terraform-azure-networking.git//modules/azurerm_nsg?ref=main"

  depends_on = [module.rg]
  nsgs       = var.nsgs
}

module "nsg_association" {
  source = "git::https://github.com/sharanjeetaulakh/terraform-azure-networking.git//modules/azurerm_nsg_asso?ref=main"

  depends_on = [
    module.subnet,
    module.nsg
  ]

  nsg_associations = {
    association01 = {
      subnet_id = data.azurerm_subnet.subnet["association01"].id

      network_security_group_id = data.azurerm_network_security_group.nsg["association01"].id
    }

    association02 = {
      subnet_id = data.azurerm_subnet.subnet["association02"].id

      network_security_group_id = data.azurerm_network_security_group.nsg["association02"].id
    }
  }
}
module "public_ip" {
  source = "git::https://github.com/sharanjeetaulakh/terraform-azure-networking.git//modules/azurerm_pip?ref=main"

  depends_on = [module.rg]

  public_ips = var.public_ips
}
module "nat_gateway" {
  source = "git::https://github.com/sharanjeetaulakh/terraform-azure-networking.git//modules/azurerm_nat_gateway?ref=main"

  depends_on   = [module.rg]
  nat_gateways = var.nat_gateways
}


module "nat_association" {
  source = "git::https://github.com/sharanjeetaulakh/terraform-azure-networking.git//modules/azurerm_nat_association?ref=main"

  depends_on = [
    module.nat_gateway,
    module.public_ip,
    module.subnet
  ]

  nat_public_ip_associations = var.nat_public_ip_associations

  nat_subnet_associations = var.nat_subnet_associations
}

module "nic" {
  source = "git::https://github.com/sharanjeetaulakh/terraform-azure-networking.git//modules/azurerm_nic?ref=main"

  nics = {
    nic01 = {
      name                          = var.nics["nic01"].name
      location                      = var.nics["nic01"].location
      resource_group_name           = var.nics["nic01"].resource_group_name
      ip_configuration_name         = var.nics["nic01"].ip_configuration_name
      private_ip_address_allocation = var.nics["nic01"].private_ip_address_allocation
      subnet_id                     = data.azurerm_subnet.nic_subnet["nic01"].id
      public_ip_address_id          = data.azurerm_public_ip.nic_pip["nic01"].id
    }
  }
}

# Linux VM module – separate root-level block
module "linux_vm" {
  source = "git::https://github.com/sharanjeetaulakh/terraform-azure-linux-vm.git//modules?ref=main"

  vms-linux = {
    vm01 = {
      name                 = var.vms-linux["vm01"].name
      resource_group_name  = var.vms-linux["vm01"].resource_group_name
      location             = var.vms-linux["vm01"].location
      size                 = var.vms-linux["vm01"].size
      admin_username       = var.vms-linux["vm01"].admin_username
      caching              = var.vms-linux["vm01"].caching
      storage_account_type = var.vms-linux["vm01"].storage_account_type
      publisher            = var.vms-linux["vm01"].publisher
      offer                = var.vms-linux["vm01"].offer
      sku                  = var.vms-linux["vm01"].sku
      version              = var.vms-linux["vm01"].version
      nic_id               = module.nic.nic_id
    }
  }

  admin_password_linux = var.admin_password_linux
}
resource "azurerm_network_security_rule" "vm_ports" {
  for_each = {
    ssh = {
      name     = "Allow-SSH-22"
      priority = 200
      port     = "22"
      source   = "49.43.90.245/32"
    }

    http = {
      name     = "Allow-HTTP-80"
      priority = 210
      port     = "80"
      source   = "*"
    }

    postgresql = {
      name     = "Allow-PostgreSQL-5432"
      priority = 220
      port     = "5432"
      source   = "10.0.0.0/16"
    }
  }

  name                       = each.value.name
  priority                   = each.value.priority
  direction                  = "Inbound"
  access                     = "Allow"
  protocol                   = "Tcp"
  source_port_range          = "*"
  destination_port_range     = each.value.port
  source_address_prefix      = each.value.source
  destination_address_prefix = "*"

  resource_group_name         = var.nsgs["nsg02"].resource_group_name
  network_security_group_name = var.nsgs["nsg02"].name

  depends_on = [module.nsg]
}
module "postgresql" {
  source = "git::https://github.com/sharanjeetaulakh/terraform-azure-postgresql-flexible-server.git//modules/azurerm_postgresql?ref=main"

  depends_on = [module.rg]

  pgsql                   = var.pgsql
  admin_password_postgresql = var.admin_password_postgresql
}