output "vm01_nic_id" {
  value = azurerm_network_interface.vm01_nic.id
}

output "vm02_nic_id" {
  value = azurerm_network_interface.vm02_nic.id
}

output "subnetinternos1_id" {
  value = azurerm_subnet.srv_internos_1.id
}

output "bastion_public_ip_id" {
  value = azurerm_public_ip.public_ip_bastion.id
}

output "bastion_subnet_id" {
  value = azurerm_subnet.bastion_subnet.id
}