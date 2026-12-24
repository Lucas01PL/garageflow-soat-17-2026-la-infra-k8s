output "vpc_id" {
  description = "ID da VPC criada"
  value       = module.vpc.vpc_id
}

output "public_subnet_ids" {
  description = "Subnets públicas para o EKS e o ALB"
  value       = module.vpc.public_subnet_ids
}

output "cluster_name" {
  description = "Nome do cluster EKS"
  value       = module.eks.cluster_name
}

output "cluster_endpoint" {
  description = "Endpoint da API do cluster EKS"
  value       = module.eks.cluster_endpoint
}

output "alb_dns_name" {
  description = "URL / DNS público do Application Load Balancer gerado na AWS"
  value       = module.alb.alb_dns_name
}

output "alb_arn" {
  description = "ARN do Application Load Balancer"
  value       = module.alb.alb_arn
}

output "alb_target_group_arn" {
  description = "ARN do Target Group associado aos nós do EKS"
  value       = module.alb.target_group_arn
}

output "node_security_group_id" {
  description = "ID do Security Group dos nós do EKS (o repo infra-db libera o banco para ele)"
  value       = module.eks.node_security_group_id
}

output "private_subnet_ids" {
  description = "Subnets privadas para o RDS (repo infra-db)"
  value       = module.vpc.private_subnet_ids
}
