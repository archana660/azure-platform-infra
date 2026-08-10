resource "azurerm_bastion_host" "prod_bastion" {

  for_each = var.c_bastion

  name                = each.value.bastion_name
  location            = each.value.location
  resource_group_name = each.value.resource_group

  sku = each.value.sku

  ip_configuration {

    name = "bastion-ip-config"

    subnet_id = data.azurerm_subnet.bastion_subnet[each.key].id

    public_ip_address_id = data.azurerm_public_ip.bastion_pip[each.key].id
  }
}