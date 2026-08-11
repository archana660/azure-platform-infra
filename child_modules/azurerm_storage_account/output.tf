output "storage_account_ids" {
  value = {
    for k, v in azurerm_storage_account.prod_stg : k => v.id
  }
}
