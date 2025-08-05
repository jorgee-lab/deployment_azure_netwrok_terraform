# Terraform Azure Infrastructure

**Descripción**  
Infraestructura gestionada con Terraform para desplegar:

- Dos Virtual Networks (cada una con una subred).
- Una VM Windows en cada subred.
- Azure Bastion para acceso seguro.
- NAT Gateway para tráfico saliente con IP pública estática.
- Peering entre las Virtual Networks.
- Separación de recursos en dos Resource Groups: `network` y `compute`.

---

## 🧭 Estructura del proyecto

```
deployment_azure_netwrok_terraform/
├── main.tf
├── providers.tf
├── variables.tf
├── terraform.tfvars
├── outputs.tf
├── modules/
│ ├── network/
│ │ ├── main.tf
│ │ ├── variables.tf
│ │ ├── outputs.tf
│ └── compute/
│ ├── main.tf
│ ├── variables.tf
│ ├── outputs.tf
└── README.md
```

## 🚀 Requisitos

- Terraform CLI versión >= 1.0
- [Azure CLI (az)] o variables de entorno para autenticación con Azure
- Suscripción Azure con permisos de Contributor u Owner
- Versión del provider: `azurerm >= 3.0`

---

## ⚙️ Flujo de uso

1. Clona el repositorio.
2. Inicializa Terraform:

```
terraform init
```
Verifica el plan:
```
terraform plan
```
Aplica los cambios:
```
terraform apply
```

## 📦 ¿Qué despliega este proyecto?

Módulo network: crea las redes VNet, subredes, NSGs, NAT Gateway, Subnet Bastion con nombre AzureBastionSubnet y una IP pública para Bastion.

Módulo compute: en base a las subredes creadas, despliega VMs Windows con IIS, y el Bastion Host con la configuración correspondiente.

Se gestiona el flujo de datos mediante variables e outputs entre módulos.

Soporte para ambientes multiventana o multi entorno usando terraform.tfvars.

## 🧭 Diagrama de arquitectura

![Diagrama de arquitectura](/azure_network.png)

## 📌 Mejores prácticas incluidas
Variables organizadas en el root y en cada módulo.

Outputs para exponer datos importantes, como IDs de red y NIC.

Estructura modular para mantener separación de responsabilidades (network vs. compute).

Tags globales aplicadas consistentemente a recursos que lo soportan.


## 🔧 Cómo extender este proyecto

Agregar balanceadores de carga entre las VMs.

Añadir funciones de auto-escalado (VM Scale Sets).

Integrar módulos para Azure Storage, Base de Datos, Key Vault.

Automatizar despliegue con Azure DevOps o GitHub Actions, usando Terraform Cloud/Enterprise como backend remoto.

