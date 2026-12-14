variable "kubernetes_version" {
  description = "Kubernetes version for the EKS lab"
  type        = string
  default     = "1.36"
}

variable "admin_cidr" {
  description = "Administrator public IPv4 address with /32"
  type        = string
}

variable "admin_principal_arn" {
  description = "IAM user or role allowed to administer the lab cluster"
  type        = string
}
