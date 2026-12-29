# NextOps – Azure Infrastructure

<p align="center">
  <a href="https://www.google.com/search?q=Terraform+Infrastructure+as+Code" target="_blank">
    <img src="https://img.shields.io/badge/Terraform-IaC-7B42BC?logo=terraform&logoColor=white" />
  </a>
  <a href="https://www.google.com/search?q=Microsoft+Azure" target="_blank">
    <img src="https://img.shields.io/badge/Microsoft-Azure-0078D4?logo=microsoftazure&logoColor=white" />
  </a>
  <a href="https://www.google.com/search?q=Terraform+Dev+QA+Environments" target="_blank">
    <img src="https://img.shields.io/badge/Environment-Dev%20%7C%20QA-2EA44F" />
  </a>
  <a href="https://www.google.com/search?q=Infrastructure+Automation" target="_blank">
    <img src="https://img.shields.io/badge/Infrastructure-Automation-0A66C2" />
  </a>
  <a href="https://github.com/sharanjeetaulakh/YOUR-REPOSITORY-NAME#readme" target="_blank">
  <img src="https://img.shields.io/badge/README-v1.1.0-blue" />
</a>
</p>
## Overview

NextOps is an Azure Infrastructure as Code (IaC) project built using Terraform. It provisions and manages reusable infrastructure components across Development (Dev) and Quality Assurance (QA) environments.

The project integrates reusable Terraform modules maintained in separate GitHub repositories to support consistent, scalable and maintainable infrastructure deployments.

## Infrastructure Components

- **Azure Resource Group** – Environment resource management.
- **Azure Storage Account** – Cloud storage infrastructure.
- **Azure Blob Container** – Organizes and manages blob storage.
- **Azure Blob** – Stores application and infrastructure-related data.
- **Azure PostgreSQL Flexible Server** – Managed database infrastructure.
- **Azure App Service Plan** – Hosting plan for web applications.
- **Python API** – Backend application hosting.
- **Node.js Dashboard** – Frontend dashboard hosting.

## Architecture

```text
                    NextOps Infrastructure
                             |
                  Terraform Configuration
                             |
              +--------------+--------------+
              |                             |
        DEV Environment               QA Environment
              |                             |
        Resource Group                Resource Group
              |                             |
      +-------+---------+           +-------+---------+
      |       |         |           |       |         |
   Storage PostgreSQL  App       Storage PostgreSQL  App
   Account  Flexible  Service    Account  Flexible  Service
      |      Server    Plan         |      Server    Plan
      |                 |           |                 |
   Container       +----+----+   Container       +----+----+
      |            |         |      |            |         |
     Blob       Python   Dashboard Blob       Python   Dashboard
                 API     Node.js               API     Node.js
```

## Reusable Terraform Modules

| Module | Repository |
|---|---|
| Resource Group | [terraform-azure-resource-group](https://github.com/sharanjeetaulakh/terraform-azure-resource-group) |
| Azure Storage | [terraform-azure-storage](https://github.com/sharanjeetaulakh/terraform-azure-storage) |
| PostgreSQL | [terraform-azure-postgresql-flexible-server](https://github.com/sharanjeetaulakh/terraform-azure-postgresql-flexible-server) |
| App Service Plan | [terraform-azure-app-service-plan](https://github.com/sharanjeetaulakh/terraform-azure-app-service-plan) |
| Linux App Service | [terraform-azure-linux-app-service](https://github.com/sharanjeetaulakh/terraform-azure-linux-app-service) |

## Repository Structure

```text
terraform-nextops-infrastructure/
│
└── environments/
    ├── dev/
    │   ├── main.tf
    │   ├── variables.tf
    │   ├── dev.tfvars
    │   ├── outputs.tf
    │   └── provider.tf
    │
    └── qa/
        ├── main.tf
        ├── variables.tf
        ├── qa.tfvars
        ├── outputs.tf
        └── provider.tf
```

## Environment Configuration

- **Dev:** Development infrastructure and application deployment.
- **QA:** Quality Assurance infrastructure for testing and validation.

Each environment maintains its own Terraform configuration and variable values.

## Prerequisites

- Terraform
- Microsoft Azure Subscription
- Azure CLI
- Git
- Azure authentication configured

## Deployment

### Development Environment

```powershell
cd environments/dev

terraform init
terraform validate
terraform plan -var-file="dev.tfvars"
terraform apply -var-file="dev.tfvars"
```

### QA Environment

```powershell
cd environments/qa

terraform init
terraform validate
terraform plan -var-file="qa.tfvars"
terraform apply -var-file="qa.tfvars"
```

## Infrastructure Management

Terraform is used to manage the infrastructure lifecycle:

- Provision Azure resources.
- Configure storage accounts, containers and blobs.
- Deploy managed PostgreSQL infrastructure.
- Manage application hosting services.
- Maintain separate Dev and QA environments.
- Reuse centralized Terraform modules.
- Maintain consistent infrastructure configurations.

## Security

- Avoid committing passwords, credentials and sensitive values.
- Keep Terraform state files out of Git.
- Use secure methods for managing secrets.
- Review Terraform plans before applying changes.
- Follow secure storage and access configurations.

## Documentation Version

**Version:** 1.1.0

**Last Updated:** December 2026

**Latest Update:** Azure Storage module integration.

---

<p align="center">
  <b>Designed and managed with Terraform on Microsoft Azure</b>
  <br/>
  <a href="https://github.com/sharanjeetaulakh">Sharanjeet Kaur</a>
</p>
