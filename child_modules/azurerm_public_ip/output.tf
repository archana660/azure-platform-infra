output "public_ip_ids" {
  value = {
    for k, v in azurerm_public_ip.prod_pip :
    k => v.id
  }
}