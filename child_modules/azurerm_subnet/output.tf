output "subnet_ids" {
  value = {
    for k, v in azurerm_subnet.prod_subnet : k => v.id
  }
}

output "subnet_name_ids" {
  value = {
    for k, v in azurerm_subnet.prod_subnet : v.name => v.id
  }
}