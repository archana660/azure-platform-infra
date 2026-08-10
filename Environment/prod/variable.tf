variable "p_rg" {}
variable "p_vnet" {}
variable "p_subnet" {}
variable "p_pip" {}
variable "p_lb" {}
variable "p_nsg" {
  type = map(any)
}
variable "p_nic" {
  type = map(any)

}
variable "p_appgw" {
  type = map(any)
}

variable "p_bastion" {
  type = map(any)
}
# variable "p_keyvault" {
#   type = map(any)

# }
variable "p_linux_vm" {

  type = map(any)

}

variable "p_windows_vm" {
  type = map(any)
}