
data "azurerm_nat_gateway" "nat" {
  for_each = var.nat_public_ip_associations

  name                = each.value.nat_gateway_name
  resource_group_name = each.value.resource_group_name
}

data "azurerm_public_ip" "public_ip" {
  for_each = var.nat_public_ip_associations

  name                = each.value.public_ip_name
  resource_group_name = each.value.resource_group_name
}

data "azurerm_subnet" "subnet" {
  for_each = var.nat_subnet_associations

  name                 = each.value.subnet_name
  virtual_network_name = each.value.virtual_network_name
  resource_group_name  = each.value.resource_group_name
}

data "azurerm_nat_gateway" "subnet_nat" {
  for_each = var.nat_subnet_associations

  name                = each.value.nat_gateway_name
  resource_group_name = each.value.resource_group_name
}