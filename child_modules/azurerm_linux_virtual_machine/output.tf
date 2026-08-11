output "linux_vm_ids" {
  value = {
    for k, v in azurerm_linux_virtual_machine.linux_vm : k => v.id
  }
}
