# =============================================================================
# Terraform Variables - AWS EKS Infrastructure
# =============================================================================
# Este arquivo define todas as variáveis utilizadas na configuração Terraform
# =============================================================================

# =============================================================================
# General Variables
# =============================================================================

variable "project_name" {
  description = "Nome do projeto"
  type        = string
  default     = "php-devops"
}

variable "environment" {
  description = "Ambiente de deploy (dev, staging, prod)"
  type        = string
  default     = "dev"
  
  validation {
    condition     = contains(["dev", "staging", "prod"], var.environment)
    error_message = "Environment must be one of: dev, staging, prod."
  }
}

variable "aws_region" {
  description = "Região AWS onde os recursos serão criados"
  type        = string
  default     = "us-east-1"
}

# =============================================================================
# VPC Variables
# =============================================================================

variable "vpc_cidr" {
  description = "CIDR block para a VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidrs" {
  description = "Lista de CIDR blocks para subnets públicas"
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "private_subnet_cidrs" {
  description = "Lista de CIDR blocks para subnets privadas"
  type        = list(string)
  default     = ["10.0.10.0/24", "10.0.20.0/24"]
}

# =============================================================================
# EKS Cluster Variables
# =============================================================================

variable "cluster_name" {
  description = "Nome do cluster EKS"
  type        = string
  default     = "php-devops-cluster"
}

variable "kubernetes_version" {
  description = "Versão do Kubernetes para o cluster EKS"
  type        = string
  default     = "1.28"
}

# =============================================================================
# Node Group Variables
# =============================================================================

variable "node_instance_types" {
  description = "Tipos de instância para os worker nodes"
  type        = list(string)
  default     = ["t3.micro"]
}

variable "node_desired_size" {
  description = "Número desejado de worker nodes"
  type        = number
  default     = 2
}

variable "node_max_size" {
  description = "Número máximo de worker nodes"
  type        = number
  default     = 4
}

variable "node_min_size" {
  description = "Número mínimo de worker nodes"
  type        = number
  default     = 1
}

variable "node_disk_size" {
  description = "Tamanho do disco para os worker nodes (GB)"
  type        = number
  default     = 20
}

# =============================================================================
# Application Variables
# =============================================================================

variable "app_name" {
  description = "Nome da aplicação"
  type        = string
  default     = "php-app"
}

variable "app_image" {
  description = "Imagem Docker da aplicação"
  type        = string
  default     = "php-devops-demo:latest"
}

variable "app_replicas" {
  description = "Número de réplicas da aplicação"
  type        = number
  default     = 2
}

variable "app_port" {
  description = "Porta da aplicação"
  type        = number
  default     = 80
}

# =============================================================================
# Monitoring Variables
# =============================================================================

variable "enable_monitoring" {
  description = "Habilitar monitoramento com Prometheus e Grafana"
  type        = bool
  default     = true
}

variable "enable_logging" {
  description = "Habilitar logging centralizado"
  type        = bool
  default     = true
}

# =============================================================================
# Security Variables
# =============================================================================

variable "allowed_cidr_blocks" {
  description = "Lista de CIDR blocks permitidos para acesso"
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "enable_encryption" {
  description = "Habilitar criptografia para volumes EBS"
  type        = bool
  default     = true
}

# =============================================================================
# Cost Optimization Variables
# =============================================================================

variable "enable_spot_instances" {
  description = "Habilitar uso de instâncias spot para economia"
  type        = bool
  default     = false
}

variable "enable_cluster_autoscaler" {
  description = "Habilitar cluster autoscaler"
  type        = bool
  default     = true
}

# =============================================================================
# Tags
# =============================================================================

variable "common_tags" {
  description = "Tags comuns para todos os recursos"
  type        = map(string)
  default = {
    Project     = "PHP DevOps Demo"
    Environment = "Development"
    ManagedBy   = "Terraform"
    Owner       = "DevOps Team"
  }
}
