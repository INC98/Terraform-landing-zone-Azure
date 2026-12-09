# Terraform Landing Zone Azure

Azure Landing Zone implementation built with Terraform using a modular Infrastructure as Code (IaC) approach.

This project demonstrates reusable Terraform modules, multi-environment deployments, dynamic resource provisioning, Azure networking, RBAC, Managed Identities and storage services.

---

## Overview

The infrastructure is organized using reusable modules and environment-specific configuration files, following common Infrastructure as Code practices.

Key objectives:

- Modular Terraform architecture
- Multi-environment deployments
- Dynamic resource provisioning with `for_each`
- Azure networking
- RBAC and Managed Identities
- Terraform state management
- Reusable Infrastructure as Code patterns

---

## Architecture

```text
Landing Zone

├── Resource Group
│
├── Virtual Network
│   └── Subnets
│       ├── app
│       ├── data
│       └── management
│
├── Key Vault
│
├── Managed Identity
│
├── Role Assignments
│
├── Storage Accounts
│   ├── app
│   ├── logs
│   └── backup
│
└── Storage Container
```

---

## Terraform Features Demonstrated

### Core Concepts

- Variables
- Outputs
- Locals
- Providers
- Environment-specific tfvars files

### Modular Design

- Reusable modules
- Module outputs and dependencies
- Module composition

### State Management

- `terraform state list`
- `terraform state show`
- `terraform state mv`
- `terraform state rm`

### Intermediate Terraform

- Maps
- Objects
- Validations
- Functions (`contains`, `lower`, `replace`)
- Data Sources
- `for_each` on resources
- `for_each` on modules

### Environment Management

Different environments can deploy different infrastructure using the same codebase.

Example:

**Development**

```text
1 subnet
1 storage account
```

**Production**

```text
3 subnets
3 storage accounts
```

---

## Repository Structure

```text
.
├── terraform
│   ├── main.tf
│   ├── variables.tf
│   ├── locals.tf
│   ├── outputs.tf
│   ├── dev.tfvars
│   └── prod.tfvars
│
└── modules
    ├── rgp
    ├── key vault
    ├── network
    ├── identity
    ├── roles
    ├── storage
    └── storage-container
```

---

## Technologies

- Terraform
- AzureRM Provider
- Azure Concepts
  - Resource Groups
  - Key vault
  - Virtual Networks
  - Subnets
  - Storage Accounts
  - Managed Identities
  - RBAC

---

## Example Usage

Development:

```bash
terraform plan -var-file="dev.tfvars"
terraform apply -var-file="dev.tfvars"
```

Production:

```bash
terraform plan -var-file="prod.tfvars"
terraform apply -var-file="prod.tfvars"
```

---

## Key Concepts Applied

- Infrastructure modularization
- Dynamic resource creation
- Environment separation
- Identity and access management
- Reusable Terraform patterns
- Azure infrastructure design

---

## Known Limitations

This project was developed using Floci AZ for local Azure emulation.

Some Azure services may present limitations compared to a real Azure subscription, particularly regarding Data Plane operations such as:

- Key Vault Data Plane validation
- Storage Account Data Plane validation

These limitations are related to the emulator implementation rather than the Terraform configuration itself.
