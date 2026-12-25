module "resource_group" {
  source          = "../../modules/azurerm_resource_group"
  resource_groups = var.resource_groups
}

module "virtual_network" {
  depends_on       = [module.resource_group]
  source           = "../../modules/azurerm_virtual_network"
  virtual_networks = var.virtual_networks
}

module "subnet" {
  depends_on            = [module.virtual_network]
  source                = "../../modules/azurerm_subnet"
  subnets               = var.subnets
  virtual_network_names = module.virtual_network.vnet_names
}

module "public_ip" {
  depends_on = [module.resource_group]
  source     = "../../modules/azurerm_public_ip"
  public_ip  = var.public_ip
}

module "network_security_group" {
  depends_on              = [module.resource_group]
  source                  = "../../modules/azurerm_network_security_group"
  network_security_groups = var.network_security_groups
}

module "network_interface" {
  depends_on         = [module.virtual_network, module.subnet, module.network_security_group, module.public_ip]
  source             = "../../modules/azurerm_network_interface"
  network_interfaces = var.network_interfaces
  nsg_ids            = module.network_security_group.nsg_ids
  subnet_ids         = module.subnet.subnet_ids
  public_ip_ids      = module.public_ip.public_ip_ids
}

module "virtual_machine" {
  depends_on       = [module.network_interface]
  source           = "../../modules/azurerm_virtual_machine"
  virtual_machines = var.virtual_machines
  nic_ids          = module.network_interface.nic_ids
}
