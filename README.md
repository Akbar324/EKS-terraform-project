# Amazon EKS with Terraform

A hands-on AWS infrastructure project that provisions a multi-AZ Amazon EKS environment using Terraform and deploys an NGINX workload on Kubernetes.

The project demonstrates Infrastructure as Code, AWS networking, managed Kubernetes, EKS access management, and Kubernetes application deployment.

---

## Architecture

The Terraform configuration provisions:

- AWS VPC
- 2 public subnets
- 2 private subnets
- Multi-AZ networking
- Amazon EKS cluster
- EKS managed node group
- EKS access entries
- Kubernetes worker nodes
- NGINX deployment
- AWS Load Balancer exposure

High-level flow:

```text
Internet
   │
   ▼
AWS Load Balancer
   │
   ▼
NGINX Kubernetes Service
   │
   ▼
NGINX Pods
   │
   ▼
Amazon EKS
   │
   ▼
Managed Node Group
   │
   ▼
Private Subnets
   │
   ▼
AWS VPC
```

---

## What This Project Creates

### Networking

- VPC: `10.0.0.0/16`
- 2 public subnets
- 2 private subnets
- Resources distributed across 2 Availability Zones

### Amazon EKS

- Managed Kubernetes cluster
- EKS managed node group
- EC2 worker nodes
- Amazon Linux 2023 node image
- EKS Access Entries for cluster access

### Kubernetes

- NGINX deployment
- Kubernetes LoadBalancer service
- External access to the NGINX workload

---

## Technologies

- Amazon Web Services
- Amazon EKS
- Amazon EC2
- Amazon VPC
- Terraform
- Kubernetes
- kubectl
- NGINX
- Git
- Linux

---

## Repository Structure

```text
.
├── eks.tf
├── outputs.tf
├── providers.tf
├── variables.tf
├── vpc.tf
├── kubernetes/
│   └── nginx-deployment.yaml
├── .gitignore
└── README.md
```

---

## Prerequisites

Install and configure:

- AWS CLI
- Terraform
- kubectl
- Git

Verify:

```bash
aws --version
terraform --version
kubectl version --client
```

Authenticate with AWS:

```bash
aws configure
```

---

## Deployment

### 1. Clone the Repository

```bash
git clone https://github.com/Akbar324/EKS-terraform-project.git
cd EKS-terraform-project
```

### 2. Initialize Terraform

```bash
terraform init
```

### 3. Validate the Configuration

```bash
terraform fmt -check
terraform validate
```

### 4. Review the Infrastructure Plan

```bash
terraform plan
```

### 5. Deploy

```bash
terraform apply
```

Review the proposed resources before confirming the deployment.

---

## Configure kubectl

After the cluster is created:

```bash
aws eks update-kubeconfig \
  --region us-east-1 \
  --name terraweek-eks
```

Verify connectivity:

```bash
kubectl get nodes
kubectl get pods -A
```

---

## Deploy NGINX

Apply the Kubernetes deployment:

```bash
kubectl apply -f kubernetes/nginx-deployment.yaml
```

Expose the workload:

```bash
kubectl expose deployment nginx-terraweek \
  --type=LoadBalancer \
  --port=80
```

Check the service:

```bash
kubectl get service nginx-terraweek
```

Once the external hostname becomes available, open it in a browser to verify the NGINX deployment.

---

## EKS Access Management

This project uses EKS Access Entries rather than relying exclusively on the legacy `aws-auth` ConfigMap workflow.

This provides a more AWS-native approach to managing access to the Kubernetes cluster.

---

## Validation

Useful checks after deployment:

```bash
terraform state list
```

```bash
kubectl get nodes -o wide
```

```bash
kubectl get deployments
```

```bash
kubectl get pods
```

```bash
kubectl get services
```

---

## Cleanup

Amazon EKS, EC2 instances, and load balancers generate AWS charges.

Delete the Kubernetes service first:

```bash
kubectl delete service nginx-terraweek
```

Then destroy the Terraform-managed infrastructure:

```bash
terraform destroy
```

Confirm that the resources have been removed from your AWS account.

---

## Learning Outcomes

This project provided hands-on practice with:

- Provisioning AWS infrastructure using Terraform
- Designing multi-AZ VPC networking
- Deploying Amazon EKS
- Creating managed Kubernetes node groups
- Managing EKS cluster access
- Connecting kubectl to EKS
- Deploying Kubernetes workloads
- Exposing applications through AWS load balancing
- Managing infrastructure lifecycle with Terraform

---

## Project Scope

This repository is a hands-on learning project focused on AWS, Terraform, EKS, and Kubernetes fundamentals.

It demonstrates a complete infrastructure deployment workflow but is intentionally smaller than a full enterprise production Kubernetes platform.

For my production-focused AWS automation work, see:

**SLIMTA Inventory Automation Platform**

https://github.com/Akbar324/slimta-inventory-showcase