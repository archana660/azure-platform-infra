data "azurerm_network_interface" "linux_nic" {

  for_each = var.c_linux_vm

  name                = each.value.nic_name
  resource_group_name = each.value.resource_group
}