resource "azurerm_storage_account" "prod_stg" {
  for_each                 = var.c_stg
  name                     = each.value.storage_account_name
  resource_group_name      = each.value.resource_group
  location                 = each.value.location
  account_tier             = each.value.account_tier
  account_replication_type = each.value.account_replication_type

}
