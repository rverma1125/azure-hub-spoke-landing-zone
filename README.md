# Azure Hub-and-Spoke Landing Zone (Terraform)

![Terraform](https://img.shields.io/badge/Terraform-1.9+-7B42BC?style=flat-square&logo=terraform&logoColor=white)
![Azure](https://img.shields.io/badge/Cloud-Microsoft_Azure-0078D4?style=flat-square&logo=microsoftazure&logoColor=white)
![Architecture](https://img.shields.io/badge/Topology-Hub_%26_Spoke-00D2FF?style=flat-square)
![License](https://img.shields.io/badge/License-MIT-10B981?style=flat-square)

Modular Terraform Infrastructure-as-Code (IaC) implementing an enterprise **Azure Hub-and-Spoke Landing Zone** with Management Group hierarchy, centralized Hub networking (`rg-hub`), VNet-peered workload spokes, and Microsoft Entra ID RBAC groups.

## Architecture

```mermaid
graph TD
    TRG[Tenant Root Group] --> PMG[Platform / Connectivity MG]
    TRG --> LMG[Landing Zone MG]
    PMG --> HUB[rg-hub: Hub VNet, Azure Firewall, Bastion, VPN GW, Private DNS]
    LMG --> SP1[rg-spoke1-vms: VMs & VMSS]
    LMG --> SP2[rg-spoke2-webapp: App Service + Private Endpoint]
    LMG --> SP3[rg-spoke3-functions: Azure Functions]
    LMG --> SP4[rg-spoke4-k8s: AKS + AGIC + ACR + Key Vault]
    HUB -->|VNet Peering| SP1
    HUB -->|VNet Peering| SP2
    HUB -->|VNet Peering| SP3
    HUB -->|VNet Peering| SP4
```

## Repository Structure

```text
azure-hub-spoke-landing-zone/
├── modules/
│   ├── hub-network/          # Hub VNet, Azure Firewall, Bastion, VPN Gateway, DNS
│   ├── spoke-network/        # Spoke VNets, Subnets, VNet Peering, Private Endpoints
│   └── entra-rbac/           # Entra ID Security Groups & RBAC role assignments
├── environments/
│   ├── dev/                  # Dev environment tfvars.example & backend config
│   ├── uat/                  # UAT environment tfvars.example & backend config
│   └── prod/                 # Prod environment tfvars.example & backend config
├── .gitignore
├── LICENSE
└── README.md
```

## Quick Start

```bash
cd environments/dev
cp terraform.tfvars.example terraform.tfvars
terraform init
terraform plan -out=tfplan
terraform apply tfplan
```
