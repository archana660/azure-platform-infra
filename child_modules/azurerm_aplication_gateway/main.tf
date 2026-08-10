resource "azurerm_application_gateway" "prod_appgw" {

  for_each = var.c_appgw

  name                = each.value.appgw_name
  location            = each.value.location
  resource_group_name = each.value.resource_group

  sku {
    name     = each.value.sku_name
    tier     = each.value.sku_tier
    capacity = each.value.capacity
  }

  gateway_ip_configuration {

    name      = "appgw-ip-config"

    subnet_id = data.azurerm_subnet.appgw_subnet[each.key].id
  }

  frontend_ip_configuration {

    name                 = each.value.frontend_ip_configuration_name
    public_ip_address_id = data.azurerm_public_ip.appgw_pip[each.key].id
  }

  frontend_port {

    name = "frontend-port-80"
    port = each.value.frontend_port
  }

  backend_address_pool {

    name = each.value.backend_pool_name

    ip_addresses = [
      "10.0.1.10"
    ]
  }

  backend_http_settings {

    name                  = each.value.http_setting_name
    cookie_based_affinity = "Disabled"
    port                  = each.value.backend_port
    protocol              = each.value.backend_protocol
    request_timeout       = 30
  }

  http_listener {

    name                           = each.value.listener_name
    frontend_ip_configuration_name = each.value.frontend_ip_configuration_name
    frontend_port_name             = "frontend-port-80"
    protocol                       = "Http"
  }

  request_routing_rule {

    name                       = each.value.routing_rule_name
    priority                   = 100
    rule_type                  = "Basic"
    http_listener_name         = each.value.listener_name
    backend_address_pool_name  = each.value.backend_pool_name
    backend_http_settings_name = each.value.http_setting_name
  }

  depends_on = [
    data.azurerm_subnet.appgw_subnet,
    data.azurerm_public_ip.appgw_pip
  ]
}