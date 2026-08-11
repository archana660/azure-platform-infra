output "lb_ids" {
  value = {
    for k, v in azurerm_lb.prod_lb : k => v.id
  }
}
