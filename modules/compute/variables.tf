variable "vm01_name" {
  description = "Nombre del servidor virtual 1"
  type        = string
}

variable "vm02_name" {
  description = "Nombre del servidor virtual 1"
  type        = string
}

variable "vnet1_name" {
  description = "Nombre de la red virtual 1"
  type        = string
}

variable "nic_id_vm01" {
  description = "ID de la interfaz de red para VM01"
  type        = string
}

variable "nic_id_vm02" {
  description = "ID de la interfaz de red para VM01"
  type        = string
}

variable "location" {
  description = "Ubicación de los recursos"
  type        = string
}

variable "rg_servers_name" {
  type = string
}

variable "tags" {
    description = "Tags del proyectos"
    type = map(string)
}

variable "bastion_subnet_1_name" {
    description = "Nombre del servidor bastion"
    type = string
}

variable "bastion_subnet_id" {
  type = string
}

variable "bastion_public_ip_id" {
  type = string
}