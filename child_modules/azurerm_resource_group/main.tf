resource "azurerm_resource_group" "prod_rg" {
  for_each   = var.c_rg
  name       = each.value.resource_group
  location   = each.value.location
  managed_by = each.value.managed_by
}


