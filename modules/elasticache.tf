resource "aws_security_group" "redis" {
  for_each    = toset(var.regions)
  name        = "${var.environments[0]}-redis-sg-${each.key}"
  description = "Allow Redis access from application workloads in ${each.key}"
  vpc_id      = aws_vpc.my_floci_vpc[each.key].id

  tags = {
    Infrastructure = var.infrastructure
    Environment    = var.environments[0]
    Region         = each.key
  }
}

resource "aws_elasticache_subnet_group" "redis" {
  for_each   = toset(var.regions)
  name       = "${var.environments[0]}-redis-subnets-${each.key}"
  subnet_ids = [aws_subnet.my_floci_private_subnet[each.key].id]

  tags = {
    Infrastructure = var.infrastructure
    Environment    = var.environments[0]
    Region         = each.key
  }
}

resource "aws_elasticache_replication_group" "mobile_cache" {
  for_each                      = toset(var.regions)
  replication_group_id          = replace("${var.environments[0]}-redis-${each.key}", "_", "-")
  replication_group_description = "Mobile cache for ${var.environments[0]} in ${each.key}"
  engine                        = "redis"
  engine_version                = var.redis_engine_version
  node_type                     = var.redis_node_type
  num_cache_clusters            = var.redis_num_cache_clusters
  automatic_failover_enabled    = var.environments[0] == "prod" ? true : false
  multi_az_enabled              = var.environments[0] == "prod" ? true : false
  subnet_group_name             = aws_elasticache_subnet_group.redis[each.key].name
  security_group_ids            = [aws_security_group.redis[each.key].id]
  at_rest_encryption_enabled    = true
  transit_encryption_enabled    = true

  tags = {
    Infrastructure = var.infrastructure
    Environment    = var.environments[0]
    Region         = each.key
  }

  depends_on = [aws_route_table_association.private_connection_association]
}