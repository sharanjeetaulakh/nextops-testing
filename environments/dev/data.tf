
data "azurerm_subnet" "subnet" {
  for_each = var.nsg_associations

  name                 = each.value.subnet_name
  virtual_network_name = each.value.virtual_network_name
  resource_group_name  = each.value.resource_group_name

  depends_on = [module.subnet]
}

data "azurerm_network_security_group" "nsg" {
  for_each = var.nsg_associations

  name                = each.value.nsg_name
  resource_group_name = each.value.resource_group_name

  depends_on = [module.nsg]
}

data "azurerm_subnet" "nic_subnet" {
  for_each = var.nics

  name                 = each.value.subnet_name
  virtual_network_name = each.value.virtual_network_name
  resource_group_name  = each.value.resource_group_name

  depends_on = [module.subnet]
}
data "azurerm_public_ip" "nic_pip" {
  for_each = var.nics

  name                = each.value.public_ip_name
  resource_group_name = each.value.resource_group_name

  depends_on = [module.public_ip]
}
