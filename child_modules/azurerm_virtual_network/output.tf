output "vnet_ids" {
  value = {
    for k, v in azurerm_virtual_network.prod_vnet : k => v.id
  }
}

output "vnet_names" {
  value = {
    for k, v in azurerm_virtual_network.prod_vnet : k => v.name
  }
}
