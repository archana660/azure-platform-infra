data "azurerm_network_interface" "windows_nic" {

  for_each = var.c_windows_vm

  name                = each.value.nic_name
  resource_group_name = each.value.resource_group
}