resource "azurerm_public_ip" "prod_pip" {
  for_each            = var.c_pip
  name                = each.value.pip_name
  resource_group_name = each.value.resource_group
  location            = each.value.location
  allocation_method   = each.value.allocation_method

  sku = "Standard"

}