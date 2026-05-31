Deploy a production-ready Amazon EKS cluster using Terraform.

## What this project creates
- VPC with public and private subnets across 2 AZs
- EKS cluster (Kubernetes 1.31)
- Managed node group (t3.small, AL2023)
- nginx deployment exposed via LoadBalancer

## Prerequisites
- AWS CLI configured (`aws configure`)
- Terraform >= 1.0
- kubectl installed

## How to deploy

```bash
# 1. Clone this repo
git clone https://github.com/YOUR-USERNAME/eks-terraform-project.git
cd eks-terraform-project

# 2. Initialize Terraform
terraform init

# 3. Review what will be created
terraform plan

# 4. Deploy (takes ~15 minutes)
terraform apply

# 5. Connect kubectl to the cluster
aws eks update-kubeconfig --region us-east-1 --name terraweek-eks

# 6. Verify
kubectl get nodes
kubectl get pods -A
```

## Deploy nginx

```bash
kubectl apply -f kubernetes/nginx-deployment.yaml
kubectl expose deployment nginx-terraweek --type=LoadBalancer --port=80
kubectl get service nginx-terraweek
```

## Cleanup (avoid AWS charges)

```bash
kubectl delete service nginx-terraweek
terraform destroy
```
## Architecture
- **VPC**: 10.0.0.0/16 with 2 private + 2 public subnets
- **EKS**: v1.31, API_AND_CONFIG_MAP auth mode
- **Nodes**: t3.small, On-Demand, AL2023
- **Access**: EKS Access Entries (not aws-auth ConfigMap)