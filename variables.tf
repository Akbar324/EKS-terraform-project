variable "region" {
  description = "The AWS region to create resources in."
  type        = string
  default     = "us-east-1"
}
variable "cluster_name" {
  description = "The name of the EKS cluster."
  type        = string
  default     = "terraweek-eks"
}
variable "cluster_version" {
  description = "The Kubernetes version for the EKS cluster."
  type        = string
  default     = "1.31"
}
variable "node_instance_type" {
  description = "The EC2 instance type for the EKS worker nodes."
  type        = string
  default     = "t3.small"
}
variable "node_desired_count" {
  description = "The desired number of worker nodes in the EKS cluster."
  type        = number
  default     = 2
}
variable "vpc_cidr" {
  description = "The CIDR block for the VPC."
  type        = string
  default     = "10.0.0.0/16"
}
