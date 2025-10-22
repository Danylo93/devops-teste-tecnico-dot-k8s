# =============================================================================
# Terraform Outputs - AWS EKS Infrastructure
# =============================================================================
# Este arquivo define os outputs da infraestrutura criada
# =============================================================================

# =============================================================================
# VPC Outputs
# =============================================================================

output "vpc_id" {
  description = "ID da VPC criada"
  value       = aws_vpc.main.id
}

output "vpc_cidr_block" {
  description = "CIDR block da VPC"
  value       = aws_vpc.main.cidr_block
}

output "public_subnet_ids" {
  description = "IDs das subnets públicas"
  value       = aws_subnet.public[*].id
}

output "private_subnet_ids" {
  description = "IDs das subnets privadas"
  value       = aws_subnet.private[*].id
}

# =============================================================================
# EKS Cluster Outputs
# =============================================================================

output "cluster_id" {
  description = "ID do cluster EKS"
  value       = aws_eks_cluster.main.id
}

output "cluster_arn" {
  description = "ARN do cluster EKS"
  value       = aws_eks_cluster.main.arn
}

output "cluster_name" {
  description = "Nome do cluster EKS"
  value       = aws_eks_cluster.main.name
}

output "cluster_endpoint" {
  description = "Endpoint do cluster EKS"
  value       = aws_eks_cluster.main.endpoint
}

output "cluster_version" {
  description = "Versão do Kubernetes do cluster"
  value       = aws_eks_cluster.main.version
}

output "cluster_security_group_id" {
  description = "ID do security group do cluster"
  value       = aws_security_group.eks_cluster.id
}

# =============================================================================
# Node Group Outputs
# =============================================================================

output "node_group_arn" {
  description = "ARN do node group"
  value       = aws_eks_node_group.main.arn
}

output "node_group_id" {
  description = "ID do node group"
  value       = aws_eks_node_group.main.id
}

output "node_group_status" {
  description = "Status do node group"
  value       = aws_eks_node_group.main.status
}

# =============================================================================
# IAM Outputs
# =============================================================================

output "cluster_role_arn" {
  description = "ARN da role do cluster EKS"
  value       = aws_iam_role.eks_cluster.arn
}

output "node_role_arn" {
  description = "ARN da role dos worker nodes"
  value       = aws_iam_role.eks_nodes.arn
}

output "oidc_provider_arn" {
  description = "ARN do OIDC provider"
  value       = aws_iam_openid_connect_provider.eks.arn
}

# =============================================================================
# Security Group Outputs
# =============================================================================

output "app_security_group_id" {
  description = "ID do security group da aplicação"
  value       = aws_security_group.app.id
}

output "nodes_security_group_id" {
  description = "ID do security group dos nodes"
  value       = aws_security_group.eks_nodes.id
}

# =============================================================================
# Connection Information
# =============================================================================

output "kubectl_config_command" {
  description = "Comando para configurar kubectl"
  value       = "aws eks update-kubeconfig --region ${var.aws_region} --name ${aws_eks_cluster.main.name}"
}

output "cluster_info" {
  description = "Informações do cluster para conexão"
  value = {
    cluster_name = aws_eks_cluster.main.name
    region       = var.aws_region
    endpoint     = aws_eks_cluster.main.endpoint
    version      = aws_eks_cluster.main.version
  }
}

# =============================================================================
# Application Deployment Info
# =============================================================================

output "deployment_instructions" {
  description = "Instruções para deploy da aplicação"
  value = {
    step_1 = "Configure kubectl: aws eks update-kubeconfig --region ${var.aws_region} --name ${aws_eks_cluster.main.name}"
    step_2 = "Deploy application: kubectl apply -f infrastructure/kubernetes/"
    step_3 = "Check status: kubectl get pods -l app=${var.app_name}"
    step_4 = "Get service: kubectl get service ${var.app_name}-service"
  }
}

# =============================================================================
# Monitoring Information
# =============================================================================

output "monitoring_info" {
  description = "Informações sobre monitoramento"
  value = {
    cloudwatch_log_group = aws_cloudwatch_log_group.eks_cluster.name
    log_retention_days   = 7
    monitoring_enabled   = var.enable_monitoring
    logging_enabled      = var.enable_logging
  }
}

# =============================================================================
# Cost Information
# =============================================================================

output "cost_optimization" {
  description = "Informações sobre otimização de custos"
  value = {
    spot_instances_enabled    = var.enable_spot_instances
    autoscaler_enabled        = var.enable_cluster_autoscaler
    node_instance_types       = var.node_instance_types
    node_desired_size         = var.node_desired_size
    node_max_size            = var.node_max_size
    node_min_size            = var.node_min_size
  }
}
