# Secure Kubernetes Platform – DevOps & DevSecOps (Terraform + Terragrunt)

This repository contains a production-grade Kubernetes platform built using Terraform, Terragrunt, and Kubernetes, with DevOps and DevSecOps best practices enforced by default.

The project provisions infrastructure, applies strong security baselines, enforces least-privilege access, implements zero-trust networking, and deploys a real working web application that runs securely under restricted policies.

---

## Project Objective

Build a secure, reproducible, and audit-ready Kubernetes platform that demonstrates how modern DevOps and DevSecOps are implemented in real production environments.

---

## High-Level Architecture

![Architecture Diagram](docs/architecture.png)

### Architecture Flow

Developer
↓
Git Repository (IaC + Application Code)
↓
Terraform Modules
↓
Terragrunt (Environment Orchestration)
↓
Kubernetes API
↓
Secure Namespace (app-dev)
↓
RBAC + NetworkPolicies + Pod Security
↓
Hardened Application (NGINX)


---

## DevSecOps Flow

![DevSecOps Flow](docs/flow.png)

Code
→ Infrastructure as Code
→ Security Baselines
→ Identity and Access Controls
→ Network Isolation
→ Runtime Security
→ Secure Application


---

## Technology Stack

| Layer | Tools |
|------|------|
| OS | Ubuntu Linux |
| Infrastructure as Code | Terraform |
| Environment Orchestration | Terragrunt |
| Container Platform | Kubernetes (Kind locally) |
| Security | Pod Security Admission (restricted) |
| Access Control | Kubernetes RBAC |
| Networking | Kubernetes NetworkPolicies |
| Runtime Hardening | Non-root containers, seccomp |
| Application | NGINX (unprivileged image) |

---

## Security Controls Implemented

### Pod Security Admission (Restricted)
- No privileged containers
- No root user
- No privilege escalation
- Dropped Linux capabilities
- Seccomp enabled

### RBAC (Least Privilege)
- Namespace-scoped ServiceAccount
- Minimal Roles
- Explicit RoleBindings
- No cluster-wide permissions

### Zero-Trust Networking
- Default deny ingress and egress
- Explicit DNS egress only
- No implicit pod-to-pod communication

### Runtime Hardening
- Non-root container images
- Writable volumes only where required
- Read-only root filesystem behavior
- Secure container ports

---

## Application Deployment

A real NGINX web application is deployed into the `app-dev` namespace.

The application:
- Runs as a non-root user
- Uses an unprivileged container image
- Complies with Pod Security Admission set to restricted
- Fails safely if misconfigured
- Requires explicit network access

This demonstrates that security is enforced first, and applications are adapted to the platform rather than weakening security controls.

---

## Repository Structure

terragrunt/
├── modules/
│ ├── kind-cluster/
│ ├── kubernetes-baseline/
│ ├── kubernetes-rbac/
│ └── kubernetes-network-policies/
│
├── env/
│ └── dev/
│ ├── kind/
│ ├── baseline/
│ ├── rbac/
│ └── network-policies/
│
├── app.yaml
├── terragrunt.hcl
└── README.md


---

## How to Run Locally

### Prerequisites
- Ubuntu Linux
- Docker
- Terraform
- Terragrunt
- kubectl
- Kind

### Steps

```bash
# Provision Kubernetes cluster
cd env/dev/kind
terragrunt apply

# Apply platform layers
cd ../baseline && terragrunt apply
cd ../rbac && terragrunt apply
cd ../network-policies && terragrunt apply

# Deploy application
kubectl apply -f app.yaml
Verify:

kubectl get pods -n app-dev
kubectl get networkpolicy -n app-dev
What This Project Demonstrates
Production-grade Infrastructure as Code

Secure Kubernetes platform design

DevSecOps enforcement at runtime

Zero-trust networking

Least-privilege access control

Terraform state reconciliation

Real application running securely under restricted policies

