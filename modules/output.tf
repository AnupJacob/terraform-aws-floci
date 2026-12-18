output "my_private_instance_id" {
  description = "Instance Id of my private instance created"
  value       = aws_instance.my_private_instance[*].id
}

output "my_public_instance_id" {
  description = "Instance ID of my public instance created"
  value       = [for instance in aws_instance.my_public_instance : instance.id]
}

output "ecr_repository_url" {
  description = "The URL of the private container registry"
  value       = aws_ecr_repository.anup_ecr_repo.repository_url
}

output "postgres_primary_endpoint" {
  description = "Send WRITE/transaction workloads to this endpoint"
  value       = { for k, v in aws_db_instance.aws_floci_postgres : k => v.endpoint }
}

output "eks_cluster_endpoint" {
  description = "The endpoint URL for your Kubernetes API control plane"
  value       = { for k, v in module.eks : k => v.cluster_endpoint }
}

output "eks_cluster_name" {
  description = "The name of the EKS cluster"
  value       = { for k, v in module.eks : k => v.cluster_name }
}


output "eks_cluster_certificate_authority_data" {
  description = "The base64 encoded certificate data required to communicate with the cluster"
  value       = { for k, v in module.eks : k => v.cluster_certificate_authority_data }
}

output "vpc_ids" {
  description = "VPC ids"
  value       = { for k, v in aws_vpc.my_floci_vpc : k => v.id }
}

output "private_subnet_ids" {
  description = "Private subnet ids"
  value       = { for k, v in aws_subnet.my_floci_private_subnet : k => v.id }
}

output "redis_replication_group_ids" {
  description = "ElastiCache replication group IDs keyed by region"
  value       = { for k, v in aws_elasticache_replication_group.mobile_cache : k => v.id }
}

output "redis_primary_endpoints" {
  description = "ElastiCache primary endpoint addresses keyed by region"
  value       = { for k, v in aws_elasticache_replication_group.mobile_cache : k => v.primary_endpoint_address }
}

output "redis_reader_endpoints" {
  description = "ElastiCache reader endpoint addresses keyed by region"
  value       = { for k, v in aws_elasticache_replication_group.mobile_cache : k => v.reader_endpoint_address }
}

output "redis_security_group_ids" {
  description = "Redis security group IDs keyed by region"
  value       = { for k, v in aws_security_group.redis : k => v.id }
}