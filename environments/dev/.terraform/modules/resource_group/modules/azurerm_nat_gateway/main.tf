resource "azurerm_nat_gateway" "nat_gateway" {
  for_each = var.nat_gateways

  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  sku_name            = each.value.sku_name
}