resource "azurerm_bastion_host" "prod_bastion" {
  for_each = var.c_bastion

  name                = each.value.bastion_name
  location            = each.value.location
  resource_group_name = each.value.resource_group
  sku                 = each.value.sku

  ip_configuration {
    name                 = "bastion-ip-config"
    subnet_id            = var.subnet_ids[each.value.subnet_name]
    public_ip_address_id = var.public_ip_ids[each.value.pip_name]
  }
}