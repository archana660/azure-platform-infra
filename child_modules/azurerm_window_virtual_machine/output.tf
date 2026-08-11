output "windows_vm_ids" {
  value = {
    for k, v in azurerm_windows_virtual_machine.windows_vm : k => v.id
  }
}
