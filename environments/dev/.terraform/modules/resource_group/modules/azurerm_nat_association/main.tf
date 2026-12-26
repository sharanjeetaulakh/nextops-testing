resource "azurerm_nat_gateway_public_ip_association" "public_ip" {
  for_each = var.nat_public_ip_associations
  nat_gateway_id = data.azurerm_nat_gateway.nat[each.key].id
  public_ip_address_id = data.azurerm_public_ip.public_ip[each.key].id
}

resource "azurerm_subnet_nat_gateway_association" "subnet_nat_gateway_asso" {
  for_each = var.nat_subnet_associations
  subnet_id = data.azurerm_subnet.subnet[each.key].id
  nat_gateway_id = data.azurerm_nat_gateway.subnet_nat[each.key].id
}