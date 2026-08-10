resource "azurerm_windows_virtual_machine" "windows_vm" {

  for_each = var.c_windows_vm

  name                = each.value.vm_name
  resource_group_name = each.value.resource_group
  location            = each.value.location
  size                = each.value.vm_size

  admin_username = each.value.admin_username
  admin_password = each.value.admin_password

  network_interface_ids = [
    data.azurerm_network_interface.windows_nic[each.key].id
  ]

  os_disk {

    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"

  }

  source_image_reference {

    publisher = "MicrosoftWindowsServer"
    offer     = "WindowsServer"
    sku       = "2022-datacenter-azure-edition"
    version   = "latest"

  }

  
}