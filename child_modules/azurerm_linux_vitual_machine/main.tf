resource "azurerm_linux_virtual_machine" "linux_vm" {

  for_each = var.c_linux_vm

  name                = each.value.vm_name
  location            = each.value.location
  resource_group_name = each.value.resource_group
  size                = each.value.vm_size

  admin_username = each.value.admin_username
  admin_password = each.value.admin_password

  disable_password_authentication = false

  network_interface_ids = [
    data.azurerm_network_interface.linux_nic[each.key].id
  ]

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {

    publisher = "Canonical"
    offer     = "ubuntu-24_04-lts"
    sku       = "server"
    version   = "latest"

  }

  
}