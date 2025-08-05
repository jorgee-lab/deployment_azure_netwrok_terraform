resource "azurerm_resource_group" "rg_network" {
  name     = var.rg_network_name
  location = var.location
  tags = var.tags
}

resource "azurerm_resource_group" "rg_servers" {
  name     = var.rg_servers_name
  location = var.location
  tags = var.tags
}

module "network" {
  source = "./modules/network"
  vnet1_name = var.vnet1_name
  vnet2_name = var.vnet2_name
  subnetinternos1_name = var.subnetinternos1_name
  subnetinternos2_name = var.subnetinternos2_name
  sg_vnet1-subnet-1_name = var.sg_vnet1_subnet_1_name
  rg_network_name  = azurerm_resource_group.rg_network.name
  location = azurerm_resource_group.rg_network.location
  vm01_nic_name = var.vm01_nic_name
  vm02_nic_name = var.vm02_nic_name
  tags = var.tags
  public_ip_bastion_name = var.public_ip_bastion_name
  nat_gateway_1_name = var.nat_gateway_1_name
  ip_nat_gateway_1_name = var.ip_nat_gateway_1_name
  # otras variables
}

module "compute" {
  source = "./modules/compute"
  vm01_name   = var.vm01_name
  vm02_name   = var.vm02_name
  vnet1_name = var.vnet1_name
  nic_id_vm01 = module.network.vm01_nic_id
  nic_id_vm02 = module.network.vm02_nic_id
  location = var.location
  rg_servers_name  = azurerm_resource_group.rg_servers.name
  tags = var.tags
  bastion_subnet_1_name = var.bastion_subnet_1_name
  bastion_public_ip_id = module.network.bastion_public_ip_id
  bastion_subnet_id = module.network.bastion_subnet_id

  # otras variables
}