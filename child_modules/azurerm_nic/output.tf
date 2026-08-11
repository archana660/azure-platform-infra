output "nic_ids" {
  value = {
    for k, v in azurerm_network_interface.prod_nic : k => v.id
  }
}
