module "rg-creation" {
  source = "../../child_modules/azurerm_resource_group"
  c_rg   = var.p_rg
}

module "vnet-creation" {
  source     = "../../child_modules/azurerm_virtual_network"
  c_vnet     = var.p_vnet
  depends_on = [module.rg-creation]
}

module "subnet-creation" {
  source     = "../../child_modules/azurerm_subnet"
  c_subnet   = var.p_subnet
  depends_on = [module.vnet-creation]
}

module "pip_creation" {
  source     = "../../child_modules/azurerm_public_ip"
  c_pip      = var.p_pip
  depends_on = [module.rg-creation]
}

module "storage_account_creation" {
  source     = "../../child_modules/azurerm_storage_account"
  c_stg      = var.p_stg
  depends_on = [module.rg-creation]
}

module "loadbalancer_creation" {
  source               = "../../child_modules/azurerm_load_balancer"
  c_lb                 = var.p_lb
  public_ip_address_id = module.pip_creation.public_ip_ids["pip1"]
}

module "nsg_creation" {
  source     = "../../child_modules/azurerm_nsg"
  c_nsgs     = var.p_nsg
  depends_on = [module.rg-creation]
}

module "nic_creation" {
  source     = "../../child_modules/azurerm_nic"
  c_nic      = var.p_nic
  subnet_ids = module.subnet-creation.subnet_ids
  depends_on = [module.subnet-creation]
}

module "appgw_creation" {
  source        = "../../child_modules/azurerm_application_gateway"
  c_appgw       = var.p_appgw
  subnet_ids    = module.subnet-creation.subnet_name_ids
  public_ip_ids = module.pip_creation.public_ip_name_ids
  depends_on = [
    module.rg-creation,
    module.subnet-creation,
    module.pip_creation
  ]
}

module "bastion_creation" {
  source        = "../../child_modules/azurerm_bastion"
  c_bastion     = var.p_bastion
  subnet_ids    = module.subnet-creation.subnet_name_ids
  public_ip_ids = module.pip_creation.public_ip_name_ids
  depends_on = [
    module.rg-creation,
    module.vnet-creation,
    module.subnet-creation,
    module.pip_creation
  ]
}

module "linux_vm_creation" {
  source     = "../../child_modules/azurerm_linux_virtual_machine"
  c_linux_vm = var.p_linux_vm
  nic_ids    = module.nic_creation.nic_ids
  depends_on = [module.nic_creation]
}

module "windows_vm_creation" {
  source       = "../../child_modules/azurerm_window_virtual_machine"
  c_windows_vm = var.p_windows_vm
  nic_ids      = module.nic_creation.nic_ids
  depends_on   = [module.nic_creation]
}