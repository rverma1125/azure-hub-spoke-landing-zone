# Azure Hub-and-Spoke Landing Zone (Terraform)

![Terraform](https://img.shields.io/badge/Terraform-1.9+-7B42BC?style=for-the-badge&logo=terraform&logoColor=white)
![Azure](https://img.shields.io/badge/Microsoft_Azure-0078D4?style=for-the-badge&logo=microsoftazure&logoColor=white)
![Architecture](https://img.shields.io/badge/Architecture-Hub_%26_Spoke-00D2FF?style=for-the-badge)
![License](https://img.shields.io/badge/License-MIT-A78BFA?style=for-the-badge)

Modular Terraform Infrastructure-as-Code (IaC) implementing the **Vistara Technologies** Azure Landing Zone with Management Groups, centralized Hub-and-Spoke networking, hybrid Site-to-Site VPN connectivity, and workload-isolated Spoke VNets.

## Architecture Overview

```mermaid
graph TD
    TRG[Tenant Root Group] --> PMG[Platform / Connectivity MG]
    TRG --> LMG[Landing Zone MG]
    PMG --> PSUB[Platform Subscription - rg-hub]
    PSUB --> HUB[Hub VNet]
    HUB --> FW[Azure Firewall]
    HUB --> BAS[Azure Bastion]
    HUB --> VPN[VPN Gateway - S2S VPN]
    HUB --> DNS[Private DNS Zones]
    LMG --> LSUB[Landing Zone Subscription]
    LSUB --> S1[rg-spoke1-vms / spoke1-Vnet]
    LSUB --> S2[rg-spoke2-webapp / spoke2-Vnet]
    LSUB --> S3[rg-spoke3-functions / spoke3-Vnet]
    LSUB --> S4[rg-spoke4-k8s / spoke4-Vnet]
    HUB -->|VNet Peering| S1
    HUB -->|VNet Peering| S2
    HUB -->|VNet Peering| S3
    HUB -->|VNet Peering| S4
```

## Repository Structure

```text
azure-hub-spoke-landing-zone/
├── modules/
│   ├── hub-network/          # Hub VNet, Azure Firewall, Bastion, VPN Gateway, DNS Zones
│   ├── spoke-network/        # Spoke VNets, Subnets, NSGs, VNet Peering
│   └── management-groups/    # Tenant Root -> Platform/Connectivity & Landing Zone MGs
├── environments/
│   ├── dev/
│   ├── uat/
│   └── prod/
├── .gitignore
├── LICENSE
└── README.md
```

## Quick Start

```bash
cd environments/prod
cp terraform.tfvars.example terraform.tfvars
terraform init
terraform plan -out=tfplan
terraform apply tfplan
```
