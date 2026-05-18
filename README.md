# MegaElectronics CI/CD

A DevOps project focused on building a complete CI/CD pipeline for MegaElectronics infrastructure and application deployment automation.

---

# 📌 Project Description

This project demonstrates how to implement a modern CI/CD workflow using Azure DevOps and Infrastructure as Code principles.

The pipeline automates:

- Infrastructure provisioning
- Server deployment
- Build and release processes
- Environment configuration
- Deployment automation

---

# 🛠️ Technologies Used

- Azure DevOps
- Terraform
- Microsoft Azure
- YAML Pipelines
- Linux
- Infrastructure as Code (IaC)

---

# 📂 Repository Structure

```bash
.
├── infrastructure/     # Terraform infrastructure files
├── pipeline-agent/     # Terraform agent using Hetzner Virtual Machine
├── pipelines/          # Azure DevOps pipeline definitions
├── src/                # Project source files
└── README.md
```

---

# 🚀 CI/CD Workflow

The CI/CD pipeline performs the following operations:

## 1. Infrastructure Provisioning

Terraform creates and manages Azure infrastructure resources automatically.

## 2. Validation

Infrastructure and configuration files are validated before deployment.

## 3. Deployment

Resources are deployed to the Azure environment through Azure DevOps pipelines.

## 4. Automation

Scripts configure services and environments automatically after deployment.

---

# 🔄 Azure DevOps Pipelines

Pipeline definitions are stored inside:

```bash
pipelines/
```

The pipelines automate:
- Infrastructure deployment
- Validation
- Environment configuration
- Release workflows

# 📄 License

This project is licensed under the MIT License.
