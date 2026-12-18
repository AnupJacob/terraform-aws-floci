output "private_instance_ids_dev" {
  value = module.dev_infrastructure.my_private_instance_id
}

output "public_instance_ids_dev" {
  value = module.dev_infrastructure.my_public_instance_id
}

output "ecr_dev_repository_name" {
  value = module.dev_infrastructure.ecr_repository_url
}

output "postgres_primary_endpoint" {
  value = module.dev_infrastructure.postgres_primary_endpoint
}

output "eks_cluster_endpoint" {
  value = module.dev_infrastructure.eks_cluster_endpoint
}

output "eks_cluster_name" {
  value = module.dev_infrastructure.eks_cluster_name
}

output "dev_redis_replication_group_ids" {
  value       = module.dev_infrastructure.redis_replication_group_ids
}

output "dev_redis_primary_endpoints" {
  value       = module.dev_infrastructure.redis_primary_endpoints
}

output "dev_redis_reader_endpoints" {
  value       = module.dev_infrastructure.redis_reader_endpoints
}

output "dev_redis_security_group_ids" {
  value       = module.dev_infrastructure.redis_security_group_ids
}