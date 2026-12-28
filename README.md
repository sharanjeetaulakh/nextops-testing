 
# NextOps – Azure Infrastructure

<p align="center">
  <img src="https://capsule-render.vercel.app/api?type=venom&height=180&color=0:0f172a,50:1d4ed8,100:06b6d4&text=NextOps%20Infrastructure&fontColor=ffffff&fontSize=38&animation=fadeIn&fontAlignY=55&desc=Terraform%20%7C%20Microsoft%20Azure%20%7C%20Infrastructure%20Automation&descAlignY=75&descSize=14" width="100%" />
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Terraform-IaC-7B42BC?logo=terraform&logoColor=white" />
  <img src="https://img.shields.io/badge/Microsoft-Azure-0078D4?logo=microsoftazure&logoColor=white" />
  <img src="https://img.shields.io/badge/Environment-Dev%20%7C%20QA-2EA44F" />
  <img src="https://img.shields.io/badge/Infrastructure-Automation-0A66C2" />
</p>

## Overview

NextOps is an Azure infrastructure project built using Terraform. It provisions and manages reusable infrastructure components across Development (Dev) and Quality Assurance (QA) environments.

The project integrates reusable Terraform modules maintained in separate GitHub repositories to support consistent and maintainable infrastructure deployments.

## Infrastructure Components

- **Azure Resource Group** – Environment resource management.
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
              +------------+------------+
              |                         |
          DEV Environment          QA Environment
              |                         |
        Resource Group             Resource Group
              |                         |
       +------+------+           +------+------+
       |             |           |             |
   PostgreSQL    App Service  PostgreSQL    App Service
                   Plan                       Plan
                    |                          |
              +-----+-----+              +-----+-----+
              |           |              |           |
          Python API  Dashboard       Python API  Dashboard
                      (Node.js)                   (Node.js)
```

## Reusable Terraform Modules

| Module | Repository |
|---|---|
| Resource Group | [terraform-azure-resource-group](https://github.com/sharanjeetaulakh/terraform-azure-resource-group) |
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
- Microsoft Azure subscription
- Azure CLI
- Git
- Azure authentication configured

## Deployment

**Development Environment**

```powershell
cd environments/dev
terraform init
terraform validate
terraform plan -var-file="dev.tfvars"
terraform apply -var-file="dev.tfvars"
```

**QA Environment**

```powershell
cd environments/qa
terraform init
terraform validate
terraform plan -var-file="qa.tfvars"
terraform apply -var-file="qa.tfvars"
```

## Infrastructure Management

Terraform is used to manage infrastructure lifecycle operations:

- Provision Azure resources.
- Update infrastructure configurations.
- Maintain separate Dev and QA environments.
- Reuse centralized Terraform modules.

## Security

- Avoid committing passwords, credentials and sensitive values.
- Keep Terraform state files out of Git.
- Use secure methods for managing secrets.
- Review Terraform plans before applying changes.

---

<p align="center">
  <img src="https://capsule-render.vercel.app/api?type=waving&height=100&color=0:0f172a,100:1d4ed8&section=footer" width="100%" />
  <b>Designed and managed with Terraform on Microsoft Azure</b>
  <br/>
  <a href="https://github.com/sharanjeetaulakh">Sharanjeet Kaur</a>
</p>
