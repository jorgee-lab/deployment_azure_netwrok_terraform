
rg_network_name = "rg_netwrok"
rg_servers_name = "rg_servers"
location = "eastus2"
vnet1_name = "vnet_1_east_us_2"
vnet2_name = "vnet_2_east_us_2"
subnetinternos1_name = "subnet_internos_1-vnet_1_east_us_2"
subnetinternos2_name = "subnet_internos_2-vnet_2_east_us_2"
sg_vnet1_subnet_1_name = "sg_vnet1_subnet_internos_1"

tags = {
    "env" = "dev"
    "owner" = "Jorge"
    "Cloud" = "Azure"
    "IAC" = "Terraform" 
    "project" = "maximo"
    "region" = "us-east-1"
}

vm01_nic_name = "nic_vm10_subnet_internos_1"
vm02_nic_name = "nic_vm02_subnet_internos_2"
vm01_name = "vm-web-1"
vm02_name = "vm-web-2"
public_ip_bastion_name = "ip_bastion_subnet_1"
bastion_subnet_1_name = "bastion_subnet_1"
nat_gateway_1_name = "nat_vnet_1-east_us_2"
ip_nat_gateway_1_name = "ip_nat-vnet_1-east_us_2"
