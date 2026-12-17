resource "aws_db_instance" "payments_ledger" {
  identifier              = "meridian-payments-pg"
  engine                  = "postgres"
  engine_version          = "15.7"
  instance_class          = "db.r6g.xlarge"
  allocated_storage       = 500
  multi_az                = true
  backup_retention_period = 14
  tags = { cluster = "eks-payments-01" }
}

resource "aws_db_instance" "orders_primary" {
  identifier              = "meridian-orders-pg"
  engine                  = "postgres"
  engine_version          = "15.7"
  instance_class          = "db.r6g.xlarge"
  allocated_storage       = 400
  multi_az                = true
  backup_retention_period = 14
  tags = { cluster = "eks-orders-01" }
}

resource "aws_db_instance" "orders_read_replica" {
  identifier          = "meridian-orders-pg-ro"
  replicate_source_db = aws_db_instance.orders_primary.identifier
  instance_class      = "db.r6g.large"
  tags = { cluster = "eks-orders-01" }
}

resource "aws_db_instance" "auth_directory" {
  identifier              = "meridian-auth-pg"
  engine                  = "postgres"
  engine_version          = "16.3"
  instance_class          = "db.r6g.large"
  allocated_storage       = 200
  multi_az                = true
  backup_retention_period = 7
  tags = { cluster = "eks-auth-01" }
}

resource "aws_db_instance" "analytics_meta" {
  identifier              = "meridian-analytics-pg"
  engine                  = "postgres"
  engine_version          = "15.7"
  instance_class          = "db.r6g.large"
  allocated_storage       = 300
  multi_az                = true
  backup_retention_period = 7
  tags = { cluster = "eks-analytics-01" }
}

resource "aws_db_instance" "catalog_core" {
  identifier              = "meridian-catalog-mysql"
  engine                  = "mysql"
  engine_version          = "8.0.36"
  instance_class          = "db.r6g.xlarge"
  allocated_storage       = 500
  multi_az                = true
  backup_retention_period = 7
  tags = { cluster = "eks-catalog-01" }
}

resource "aws_db_instance" "catalog_core_ro" {
  identifier          = "meridian-catalog-mysql-ro"
  replicate_source_db = aws_db_instance.catalog_core.identifier
  instance_class      = "db.r6g.large"
  tags = { cluster = "eks-catalog-01" }
}

resource "aws_db_instance" "fulfillment_db" {
  identifier              = "meridian-fulfillment-mysql"
  engine                  = "mysql"
  engine_version          = "8.0.36"
  instance_class          = "db.r6g.large"
  allocated_storage       = 250
  multi_az                = true
  backup_retention_period = 7
  tags = { cluster = "eks-orders-01" }
}

resource "aws_db_instance" "billing_archive" {
  identifier              = "meridian-billing-mysql"
  engine                  = "mysql"
  engine_version          = "8.0.36"
  instance_class          = "db.r6g.large"
  allocated_storage       = 250
  multi_az                = true
  backup_retention_period = 7
  tags = { cluster = "eks-payments-01" }
}

resource "aws_db_instance" "catalog_legacy" {
  identifier              = "meridian-catalog-legacy"
  engine                  = "mariadb"
  engine_version          = "10.11"
  instance_class          = "db.r6g.large"
  allocated_storage       = 200
  multi_az                = true
  backup_retention_period = 7
  tags = { cluster = "eks-catalog-01" }
}

resource "aws_elasticache_replication_group" "auth_sessions" {
  replication_group_id       = "meridian-auth-sessions"
  engine                     = "redis"
  engine_version             = "7.1"
  node_type                  = "cache.r6g.large"
  num_cache_clusters         = 2
  automatic_failover_enabled = true
  snapshot_retention_limit   = 7
}

resource "aws_elasticache_replication_group" "cart_sessions" {
  replication_group_id       = "meridian-cart-sessions"
  engine                     = "redis"
  engine_version             = "7.1"
  node_type                  = "cache.r6g.large"
  num_cache_clusters         = 2
  automatic_failover_enabled = true
  snapshot_retention_limit   = 7
}

resource "aws_elasticache_replication_group" "catalog_cache" {
  replication_group_id       = "meridian-catalog-cache"
  engine                     = "redis"
  engine_version             = "7.1"
  node_type                  = "cache.m6g.large"
  num_cache_clusters         = 2
  automatic_failover_enabled = true
  snapshot_retention_limit   = 0
}

resource "aws_elasticache_replication_group" "search_cache" {
  replication_group_id       = "meridian-search-cache"
  engine                     = "redis"
  engine_version             = "7.1"
  node_type                  = "cache.m6g.large"
  num_cache_clusters         = 2
  automatic_failover_enabled = true
  snapshot_retention_limit   = 0
}
