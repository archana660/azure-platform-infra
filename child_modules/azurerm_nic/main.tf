resource "azurerm_network_interface" "prod_nic" {

  for_each = var.c_nic

  name                = each.key
  location            = each.value.location
  resource_group_name = each.value.resource_group

  dynamic "ip_configuration" {

    for_each = each.value.ip_configurations

    content {

      name = ip_configuration.key

      subnet_id = var.subnet_ids[
        ip_configuration.value.subnet_id
      ]

      private_ip_address_allocation = ip_configuration.value.allocation_method
    }
  }
}