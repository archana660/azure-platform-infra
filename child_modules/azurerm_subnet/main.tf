resource "azurerm_subnet" "prod_subnet" {
  for_each             = var.c_subnet
  name                 = each.value.subnet_name
  virtual_network_name = each.value.vnet_name
  resource_group_name  = each.value.resource_group
  address_prefixes     = each.value.address_prefixes

}