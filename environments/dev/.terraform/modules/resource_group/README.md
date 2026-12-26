# Terraform Azure Networking

Reusable and modular Terraform implementation for provisioning and managing Azure Networking infrastructure across multiple environments.

## Overview

This repository provides reusable Terraform modules for Azure networking components, following Infrastructure as Code (IaC) best practices.

The infrastructure is designed to be modular, scalable, and environment-independent. Environment configurations can be added or modified based on project requirements and testing needs.

## Azure Resources

| Resource | Terraform Resource |
|---|---|
| Virtual Network | `azurerm_virtual_network` |
| Subnet | `azurerm_subnet` |
| Network Security Group | `azurerm_network_security_group` |
| NSG Association | `azurerm_subnet_network_security_group_association` |
| Public IP | `azurerm_public_ip` |
| NAT Gateway | `azurerm_nat_gateway` |
| NAT Associations | NAT Gateway Public IP and Subnet Associations |
| Network Interface (NIC) | `azurerm_network_interface` |

## Repository Structure

```text
terraform-azure-networking/
│
├── modules/
│   ├── azurerm_vnet/
│   ├── azurerm_subnet/
│   ├── azurerm_nsg/
│   ├── azurerm_nsg_association/
│   ├── azurerm_public_ip/
│   ├── azurerm_nat_gateway/
│   ├── azurerm_nat_association/
│   └── azurerm_nic/
│
└── environment/
    ├── dev/
    │   ├── main.tf
    │   ├── provider.tf
    │   ├── variable.tf
    │   └── dev.tfvars
    │
    ├── qa/
    │   ├── main.tf
    │   ├── provider.tf
    │   ├── variable.tf
    │   └── qa.tfvars
    │
    └── prod/
        ├── main.tf
        ├── provider.tf
        ├── variable.tf
        └── prod.tfvars
```

*Environment folders are examples. Add, rename, or remove environments according to project requirements, testing needs, and deployment strategy.*

## Environment Configuration

Each environment maintains its own configuration and variable values.

| Environment | Purpose |
|---|---|
| dev | Development and initial validation |
| qa | Quality assurance and testing |
| testing | Dedicated testing environment, if required |
| uat | User acceptance testing, if required |
| preprod | Pre-production validation, if required |
| prod | Production deployment |

The same reusable modules can be deployed across environments with different `.tfvars` configurations.

## Deployment Workflow

1. Configure Azure authentication and subscription.
2. Select the required environment directory.
3. Update environment-specific `.tfvars` values.
4. Initialize Terraform.
5. Validate Terraform configuration.
6. Review the execution plan.
7. Apply the infrastructure changes.

```bash
terraform init
terraform fmt -recursive
terraform validate
terraform plan -var-file="dev.tfvars"
terraform apply -var-file="dev.tfvars"
```

Run commands from the selected environment directory and replace `dev.tfvars` with the appropriate environment file.

## Infrastructure Architecture

```text
Resource Group
     |
Virtual Network
     |
   Subnet
     |
     +------ Network Security Group
     |              |
     |        NSG Association
     |
     +------ NAT Gateway
     |              |
     |        NAT Associations
     |
     +------ Network Interface
     |
  Public IP
```

## Best Practices

- Use reusable and independent Terraform modules.
- Maintain separate configurations for each environment.
- Use variables and `.tfvars` files for environment-specific values.
- Follow consistent Azure resource naming conventions.
- Use Terraform remote state for team collaboration.
- Apply appropriate NSG security rules.
- Use tags for resource management and cost tracking.
- Review Terraform plans before applying changes.
- Never commit secrets, state files, or `.terraform` directories.

## Technology Stack

- Microsoft Azure
- Terraform
- AzureRM Provider
- Infrastructure as Code (IaC)
- Git and GitHub

## Objective

To build reusable, scalable, and maintainable Azure networking infrastructure that can be deployed consistently across development, testing, and production environments.

---

**Maintained by:** [@sharanjeetaulakh](https://github.com/sharanjeetaulakh)
