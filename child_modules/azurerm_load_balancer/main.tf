# data "azurerm_public_ip" "prod_pip" {
#     for_each = var.c_lb
#   name                = each.value.pip_name
#   resource_group_name = each.value.resource_group
# }

resource "azurerm_lb" "prod_lb" {
  for_each            = var.c_lb
  name                = each.value.lb_name
  location            = each.value.location
  resource_group_name = each.value.resource_group

  frontend_ip_configuration {
    name                 = each.value.ip_configuration
    public_ip_address_id = var.public_ip_address_id
  }
}