#### Red Virtual 1 ####

resource "azurerm_virtual_network" "vnet_1_east_us_2" {
  name                = var.vnet1_name
  address_space       = ["172.16.0.0/16"]
  location            = var.location
  resource_group_name = var.rg_network_name
}

#### Parametros subred de bastion ####

resource "azurerm_subnet" "bastion_subnet" {
  name                 = "AzureBastionSubnet"
  resource_group_name  = var.rg_network_name
  virtual_network_name = azurerm_virtual_network.vnet_1_east_us_2.name
  address_prefixes     = ["172.16.250.0/26"]
}

resource "azurerm_public_ip" "public_ip_bastion" {
  name                = var.public_ip_bastion_name
  location            = var.location
  resource_group_name = var.rg_network_name
  allocation_method   = "Static"
  sku                 = "Standard"
}

#### SubRed Virtual 1 ####

resource "azurerm_subnet" "srv_internos_1" {
  name                 = var.subnetinternos1_name
  resource_group_name  = var.rg_network_name
  virtual_network_name = azurerm_virtual_network.vnet_1_east_us_2.name
  address_prefixes     = ["172.16.0.0/24"]

}

#### Tarjeta de red MV 01 ####

resource "azurerm_network_interface" "vm01_nic" {
  name                = var.vm01_nic_name
  location            = var.location
  resource_group_name = var.rg_network_name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = azurerm_subnet.srv_internos_1.id
    private_ip_address_allocation = "Dynamic"
  }
}

#### Grupo de seguridad ####

resource "azurerm_network_security_group" "sg_vnet1_subnet-internos-1" {
  name                = var.sg_vnet1-subnet-1_name
  location            = var.location
  resource_group_name = var.rg_network_name

  security_rule {
    name                       = "http-port"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "80"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }
    tags = var.tags
}

#### Red Virtual 2 ####

resource "azurerm_virtual_network" "vnet_2_east_us_2" {
  name                = var.vnet2_name
  address_space       = ["172.17.0.0/16","172.18.0.0/16"]
  location            = var.location
  resource_group_name = var.rg_network_name
  tags = var.tags
}

#### SubRed Virtual 2 ####

resource "azurerm_subnet" "srv_internos-2" {
  name                 = var.subnetinternos2_name
  resource_group_name  = var.rg_network_name
  virtual_network_name = azurerm_virtual_network.vnet_2_east_us_2.name
  address_prefixes     = ["172.17.0.0/24"]

}

#### Tarjeta de red MV 01 ####

resource "azurerm_network_interface" "vm02_nic" {
  name                = var.vm02_nic_name
  location            = var.location
  resource_group_name = var.rg_network_name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = azurerm_subnet.srv_internos_1.id
    private_ip_address_allocation = "Dynamic"
  }
}

#### NAT Gateway ####

resource "azurerm_nat_gateway" "nat_gateway_1" {
  name                    =  var.nat_gateway_1_name
  location                = var.location
  resource_group_name     = var.rg_network_name
  sku_name                = "Standard"
  idle_timeout_in_minutes = 10
  zones                   = ["1"]
}
  #IP Publica NAT Gateway#
resource "azurerm_public_ip" "ip_nat_gateway_1" {
  name                = var.ip_nat_gateway_1_name
  location            = var.location
  resource_group_name = var.rg_network_name
  allocation_method   = "Static"
  sku                 = "Standard"
}
  #Asociacion IP Publica NAT Gateway#

resource "azurerm_nat_gateway_public_ip_association" "example" {
  nat_gateway_id       = azurerm_nat_gateway.nat_gateway_1.id
  public_ip_address_id = azurerm_public_ip.ip_nat_gateway_1.id
}