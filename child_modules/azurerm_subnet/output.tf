output "subnet_ids" {
  value = {
    for k, v in azurerm_subnet.prod_subnet : k => v.id
  }
}