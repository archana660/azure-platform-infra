resource "azurerm_virtual_network" "prod_vnet" {

  for_each            = var.c_vnet
  name                = each.value.vnet_name
  resource_group_name = each.value.resource_group
  location            = each.value.location
  address_space       = each.value.address_space

}