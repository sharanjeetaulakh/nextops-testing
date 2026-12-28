
data "azurerm_storage_account" "storage_account" {
  for_each = var.storage_accounts

  name                = each.value.name
  resource_group_name = each.value.resource_group_name
}

data "azurerm_storage_container" "container" {
  for_each = var.blobs

  name               = each.value.container_name
  storage_account_id = data.azurerm_storage_account.storage_account[each.value.storage_key].id
}