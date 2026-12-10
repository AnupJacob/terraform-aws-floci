# ☁️ AWS & Kubernetes Infrastructure with Terraform (`terraform-aws-floci`)

![Terraform](https://img.shields.io/badge/Terraform-7B42BC?style=for-the-badge&logo=terraform&logoColor=white)
![AWS](https://img.shields.io/badge/AWS-FF9900?style=for-the-badge&logo=amazonwebservices&logoColor=white)
![Kubernetes](https://img.shields.io/badge/Kubernetes-326CE5?style=for-the-badge&logo=kubernetes&logoColor=white)
![GitHub Actions](https://img.shields.io/badge/GitHub%20Actions-2088FF?style=for-the-badge&logo=githubactions&logoColor=white)

## 🎯 Project Purpose
This repository serves as a hands-on engineering showcase demonstrating end-to-end **Infrastructure-as-Code (IaC)** workflows across **AWS**, **Terraform**, and **Kubernetes**. Rather than relying on monolithic scripts, this project implements modular design, environment isolation, local Floci emulation, and automated architecture diagram generation to provision and document repeatable cloud infrastructure.

---

## 🏗️ Architectural & Engineering Highlights
- **DRY Modular Design (`modules/`):** Abstracted core cloud resources into reusable, composable Terraform modules to minimize code duplication and simplify maintenance.
- **Multi-Environment Isolation (`Environments/`):** Structured configurations across `Dev`, `Staging`, and `Prod`, each using its own `terraform.tfvars` file and environment-specific naming conventions.
- **Consolidated Provider Configuration:** Standardized provider setup across environment workflows (`provider.tf`) for consistent runs against local emulated endpoints (`http://localhost:4566`).
- **Automated Kubernetes Orchestration:** End-to-end cluster provisioning and worker node configuration automated via Terraform.
- **Automated Architecture Diagrams:** Generates tiered environment architecture diagrams (`Security & Keys`, `Data & Storage`, `Networking & VPC`, `Compute & Containers`) via Graphviz and CI workflows triggered only for environments with active changes.

---

## 📂 Repository Structure
```text
terraform-aws-floci/
├── .github/
│   └── workflows/          # CI workflows for change detection & diagram generation
├── Environments/
│   ├── Dev/                # Dev configuration & terraform.tfvars
│   ├── Staging/            # Staging configuration & terraform.tfvars
│   └── Prod/               # Production configuration & terraform.tfvars
├── modules/                # Reusable Terraform infrastructure & K8s modules
├── main.tf                 # Core resource orchestration
├── variables.tf            # Input variable definitions
├── locals.tf               # Local expressions and naming conventions
├── output.tf               # Exported resource attributes & cluster endpoints
└── provider.tf             # Provider configurations
```

---

## 🛠️ Skills & Concepts Demonstrated
* **Cloud Architecture (AWS):** IAM roles/policies, VPC networking, security groups, and compute provisioning.
* **Infrastructure as Code (Terraform):** Module authoring, terraform.tfvars parameterization, dependency management, and declarative state workflows.
* **Container Orchestration (Kubernetes):** Cluster bootstrapping, networking setup, and declarative workload readiness.
* **CI/CD & Diagram Automation:** Path-filtered GitHub Actions matrix runs, pinned release binary downloads (avoiding unpinned/missing release artifacts), and Graphviz diagram rendering.

---

## 🚀 Quick Start / Usage

```bash
# 1. Clone the repository
# Clone via HTTPS
git clone https://github.com/AnupJacob/terraform-aws-floci.git
OR
# clone via SSH
git clone git@github.com:AnupJacob/terraform-aws-floci.git

cd terraform-aws-floci

# 2. Initialize Terraform & download providers
terraform init

# 3. Review the execution plan
terraform plan

# 4. Provision the AWS infrastructure & Kubernetes cluster
terraform apply

# 5. Tear down emulated resources
terraform destroy

```
