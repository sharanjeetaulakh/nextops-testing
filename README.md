# 🐘 Azure PostgreSQL Flexible Server – Terraform

<p align="center">
  <img src="https://img.shields.io/badge/Terraform-Infrastructure%20as%20Code-7B42BC?style=for-the-badge&logo=terraform&logoColor=white" />
  <img src="https://img.shields.io/badge/Microsoft-Azure-0078D4?style=for-the-badge&logo=microsoftazure&logoColor=white" />
  <img src="https://img.shields.io/badge/Service-PaaS-00A4EF?style=for-the-badge&logo=microsoftazure&logoColor=white" />
  <img src="https://img.shields.io/badge/Database-PostgreSQL-4169E1?style=for-the-badge&logo=postgresql&logoColor=white" />
</p>

## 📌 Project Overview

This repository provides a reusable and environment-based Terraform implementation for deploying **Azure Database for PostgreSQL Flexible Server**.

Azure Database for PostgreSQL Flexible Server is a fully managed **Platform as a Service (PaaS)** offering. Azure manages the underlying infrastructure, operating system, and database platform, allowing users to focus on database administration, data, configurations, and access management.

The infrastructure follows a modular approach, where a common PostgreSQL module is consumed by separate Dev and QA environment configurations.

## ☁️ Azure PaaS Service

**Service Model:** Platform as a Service (PaaS)

With Azure PostgreSQL Flexible Server:

- Azure manages the underlying compute infrastructure.
- Azure manages the operating system and database platform.
- Database configuration and parameters can be customized.
- Users manage databases, data, users, and access permissions.
- Networking and firewall rules control database connectivity.

## 🏗️ Architecture

```text
                    Microsoft Azure
                           |
                           |
                  Terraform (IaC)
                           |
                   Environment Config
                           |
                 +---------+---------+
                 |                   |
                 v                   v
           Dev Environment     QA Environment
                 |                   |
                 +---------+---------+
                           |
                           v
                Reusable PostgreSQL
                       Module
                           |
                           v
             Azure PostgreSQL Flexible
                       Server
                           |
                  Azure PaaS Service
                           |
                 +---------+---------+
                 |                   |
                 v                   v
             Database           Networking
                                     |
                                     v
                          Public Access & Firewall
```

## ✨ Key Features

- **Azure PaaS Service:** Fully managed PostgreSQL database platform.
- **Reusable Terraform Module:** Common PostgreSQL infrastructure configuration.
- **Environment-Based Deployment:** Separate Dev and QA configurations.
- **Azure PostgreSQL Flexible Server:** Provision managed PostgreSQL infrastructure.
- **Configurable Compute SKUs:** Customize server compute configuration.
- **Networking Configuration:** Configure database connectivity.
- **Firewall Rules:** Control database access through allowed IP addresses.
- **Database Parameters:** Manage PostgreSQL server configuration.
- **Infrastructure Automation:** Provision and manage infrastructure using Terraform.

## 🛠️ Technology Stack

| Technology | Purpose |
|---|---|
| Microsoft Azure | Cloud Infrastructure |
| Azure Database for PostgreSQL | Managed PaaS Database |
| Terraform | Infrastructure as Code |
| AzureRM Provider | Azure Resource Provisioning |
| Git & GitHub | Version Control |

## 📂 Repository Structure

```text
terraform-azure-postgresql-flexible-server/
│
├── environments/
│   ├── dev/
│   │   ├── main.tf
│   │   └── variable.tf
│   │
│   └── qa/
│       ├── main.tf
│       └── variable.tf
│
├── modules/
│   └── azurerm_postgresql/
│
└── README.md
```

### Directory Overview

| Directory / File | Responsibility |
|---|---|
| `environments/dev` | Development environment configuration |
| `environments/qa` | QA environment configuration |
| `modules/azurerm_postgresql` | Reusable PostgreSQL infrastructure module |
| `main.tf` | Environment-specific Terraform configuration |
| `variable.tf` | Input variable declarations |

## ⚙️ Prerequisites

- Active Microsoft Azure Subscription
- Terraform CLI
- Azure CLI
- Git
- Appropriate Azure permissions

## 🚀 Deployment Guide

### 1. Clone Repository

```bash
git clone https://github.com/sharanjeetaulakh/terraform-azure-postgresql-flexible-server.git
```

### 2. Navigate to Repository

```bash
cd terraform-azure-postgresql-flexible-server
```

### 3. Authenticate with Azure

```bash
az login
```

Verify the active subscription:

```bash
az account show
```

### 4. Deploy Dev Environment

Initialize Terraform:

```bash
terraform -chdir=environments/dev init
```

Validate configuration:

```bash
terraform -chdir=environments/dev validate
```

Review infrastructure changes:

```bash
terraform -chdir=environments/dev plan
```

Deploy infrastructure:

```bash
terraform -chdir=environments/dev apply
```

### 5. Deploy QA Environment

Initialize Terraform:

```bash
terraform -chdir=environments/qa init
```

Validate configuration:

```bash
terraform -chdir=environments/qa validate
```

Review infrastructure changes:

```bash
terraform -chdir=environments/qa plan
```

Deploy infrastructure:

```bash
terraform -chdir=environments/qa apply
```

## 🔐 Security Considerations

- Restrict PostgreSQL firewall access to trusted IP addresses.
- Avoid hardcoding administrator credentials.
- Never commit passwords or sensitive configuration values to GitHub.
- Use secure credential management.
- Follow least-privilege access principles.
- Review database connectivity settings before deployment.
```
## 🎯 Project Objectives

This project demonstrates practical experience with:

- Azure PaaS Database Provisioning
- Terraform Module Reusability
- Environment-Based Infrastructure Management
- PostgreSQL Flexible Server Configuration
- Database Networking and Firewall Management
- Infrastructure Automation using Terraform



GitHub: [@sharanjeetaulakh](https://github.com/sharanjeetaulakh)

---
