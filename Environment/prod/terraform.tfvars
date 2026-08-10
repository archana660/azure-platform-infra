p_rg = {
  rg1 = {
    resource_group = "rg-prod-gemynix"
    location       = "Central US"
    managed_by     = "GG"
  }

}
p_vnet = {
  vnet1 = {
    vnet_name      = "prod-gemynix-vnet"
    resource_group = "rg-prod-gemynix"
    location       = "Central US"
    address_space  = ["10.0.0.0/16"]
  }
}
p_subnet = {
  subnet1 = {
    subnet_name      = "prod-frontend-subnet"
    vnet_name        = "prod-gemynix-vnet"
    resource_group   = "rg-prod-gemynix"
    address_prefixes = ["10.0.1.0/26"]
  }
  subnet2 = {
    subnet_name      = "prod-backend-subnet"
    vnet_name        = "prod-gemynix-vnet"
    resource_group   = "rg-prod-gemynix"
    address_prefixes = ["10.0.2.0/26"]
  }
  subnet3 = {
    subnet_name      = "AzureBastionSubnet"
    vnet_name        = "prod-gemynix-vnet"
    resource_group   = "rg-prod-gemynix"
    address_prefixes = ["10.0.3.0/26"]
  }
  subnet4 = {

    subnet_name      = "prod-appgw-subnet"
    vnet_name        = "prod-gemynix-vnet"
    resource_group   = "rg-prod-gemynix"
    address_prefixes = ["10.0.4.0/27"]
  }

}
# p_stg = {
#   stg1 = {
#     storage_account_name     = "gemynixkastorageaccount"
#     resource_group           = "rg-prod-gemynix"
#     location                 = "Central US"
#     account_tier             = "Standard"
#     account_replication_type = "LRS"

#   }
# }
p_pip = {
  pip1 = {
    pip_name          = "gemynix_public_ip"
    resource_group    = "rg-prod-gemynix"
    location          = "Central US"
    allocation_method = "Static"
  }
  appgw-pip = {
    pip_name          = "gemynix_appgw_public_ip"
    resource_group    = "rg-prod-gemynix"
    location          = "Central US"
    allocation_method = "Static"
  }
  bastion-pip = {

    pip_name          = "gemynix-bastion-pip"
    resource_group    = "rg-prod-gemynix"
    location          = "Central US"
    allocation_method = "Static"
  }
  # lb-pip = {
  #   pip_name          = "gemynix_lb_public_ip"
  #   resource_group    = "rg-prod-gemynix"
  #   location          = "Central US"
  #   allocation_method = "Static"
  # }
}
p_lb = {
  lb1 = {
    lb_name          = "gymynix_prod_lb"
    resource_group   = "rg-prod-gemynix"
    location         = "Central US"
    ip_configuration = "gemynixprodfrontendip"
    pip_name         = "gemynix_lb_public_ip"
  }
}
p_nsg = {
  web-nsg = {
    location       = "Central US"
    resource_group = "rg-prod-gemynix"
    security_rule = {
      allow-http = {
        priority                   = 100
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "80"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
      }

      allow-https = {
        priority                   = 110
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "443"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
      }
    }
  }
  app-nsg = {
    location       = "Central US"
    resource_group = "rg-prod-gemynix"

    security_rule = {
      allow-app = {
        priority                   = 100
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "8080"
        source_address_prefix      = "10.0.1.0/24"
        destination_address_prefix = "*"
      }
    }
  }
}
p_nic = {
  web-nic = {
    location       = "Central US"
    resource_group = "rg-prod-gemynix"

    ip_configurations = {
      web-ip = {
        subnet_id         = "subnet1"
        allocation_method = "Dynamic"
      }
    }
  }

  app-nic = {
    location       = "Central US"
    resource_group = "rg-prod-gemynix"

    ip_configurations = {
      app-ip = {
        subnet_id         = "subnet2"
        allocation_method = "Dynamic"
      }
    }
  }
}
p_appgw = {

  appgw1 = {

    appgw_name     = "gemynix-prod-appgw"
    resource_group = "rg-prod-gemynix"
    location       = "Central US"
    vnet_name      = "prod-gemynix-vnet"
    pip_name       = "gemynix_public_ip"

    sku_name = "Standard_v2"
    sku_tier = "Standard_v2"
    capacity = 1

    frontend_port = 80

    frontend_ip_configuration_name = "appgw-frontend-ip"

    subnet_name = "prod-appgw-subnet"

    backend_port     = 80
    backend_protocol = "Http"

    backend_pool_name = "gemynix-backend-pool"
    http_setting_name = "gemynix-http-setting"
    listener_name     = "gemynix-http-listener"
    routing_rule_name = "gemynix-routing-rule"
  }
}
p_bastion = {

  bastion1 = {

    bastion_name   = "gemynix-prod-bastion"
    resource_group = "rg-prod-gemynix"
    location       = "Central US"

    vnet_name   = "prod-gemynix-vnet"
    subnet_name = "AzureBastionSubnet"

    pip_name = "gemynix-bastion-pip"

    sku = "Basic"
  }
}
# p_keyvault = {


#   kv1 = {

#     keyvault_name  = "gemynix-prod-kv"
#     resource_group = "rg-prod-gemynix"
#     location       = "Central US"

#     sku_name = "standard"

#     soft_delete_retention_days = 7

#     purge_protection_enabled = false

#   }
# }
p_linux_vm = {

  frontend = {

    vm_name        = "gemynix-prod-frontend-vm"
    resource_group = "rg-prod-gemynix"
    location       = "Central US"

    vm_size = "Standard_D2lds_v7"

    nic_name = "web-nic"

    admin_username = "Devopsinsider"
    admin_password = "Admin@1234"

    role = "Frontend"
  }


  backend = {

    vm_name        = "gemynix-prod-backend-vm"
    resource_group = "rg-prod-gemynix"
    location       = "Central US"

    vm_size = "Standard_D2lds_v7"

    nic_name = "app-nic"

    admin_username = "Devopsinsider"
    admin_password = "Admin@1234"

    role = "Backend"
  }
}
p_windows_vm = {
  windows1 = {
    vm_name        = "gemynix-prod-windows-vm"
    resource_group = "rg-prod-gemynix"
    location       = "Central US"

    vm_size = "Standard_D2lds_v7"

    nic_name = "windows-nic"

    admin_username = "Devopsinsider"
    admin_password = "Admin@1234"

    role = "Windows"
  }
}