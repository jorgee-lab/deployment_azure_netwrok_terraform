variable "rg_network_name" {
  description = "Nombre del resource group donde se crearán los recursos de red"
  type        = string
}

variable "rg_servers_name" {
  description = "Nombre del resource group donde se crearán los recursos de computo"
  type        = string
}


variable "location" {
  description = "Ubicación de los recursos"
  type        = string
}

variable "tags" {
    description = "Tags del proyectos"
    type = map(string)
}

variable "vm01_nic_name" {
  description = "Nombre de la tarjeta NIC 1"
  type        = string
}

variable "vm02_nic_name" {
  description = "Nombre de la tarjeta NIC 1"
  type        = string
}
variable "vnet1_name" {
  description = "Nombre de la red virtual 1"
  type        = string
}

variable "vnet2_name" {
  description = "Nombre de la red virtual 2"
  type        = string
}

variable "subnetinternos1_name" {
  description = "Nombre de la subred virtual 1"
  type        = string
}

variable "subnetinternos2_name" {
  description = "Nombre de la subred virtual 2"
  type        = string
}

variable "sg_vnet1_subnet_1_name" {
  description = "Nombre del grupo de seguridad de la subnet internos 1"
  type        = string
}

variable "vm01_name" {
  description = "Nombre del servidor virtual 1"
  type        = string
}

variable "vm02_name" {
  description = "Nombre del servidor virtual 1"
  type        = string
}

variable "public_ip_bastion_name" {
  type = string
}

variable "bastion_subnet_1_name" {
    description = "Nombre del servidor bastion"
    type = string
}

variable "nat_gateway_1_name" {
  type = string
}

variable "ip_nat_gateway_1_name" {
  type = string
}