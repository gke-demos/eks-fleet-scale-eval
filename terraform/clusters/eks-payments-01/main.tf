resource "aws_vpc" "eks_payments_01" {
  cidr_block           = "10.10.0.0/16"
  enable_dns_hostnames = true
  enable_dns_support   = true
  tags = { Name = "eks-payments-01-vpc" }
}

resource "aws_vpc_ipv4_cidr_block_association" "eks_payments_01_pods" {
  vpc_id     = aws_vpc.eks_payments_01.id
  cidr_block = "100.64.0.0/16"
}

resource "aws_route" "eks_payments_01_tgw_corp" {
  route_table_id         = aws_route_table.eks_payments_01_private.id
  destination_cidr_block = "10.64.0.0/12"
  transit_gateway_id     = "tgw-0987654321fedcba0"
}

resource "aws_eks_cluster" "eks_payments_01" {
  name     = "eks-payments-01"
  version  = "1.32"
  role_arn = "arn:aws:iam::111111111111:role/eks-payments-01-cluster-role"
  access_config {
    authentication_mode = "API_AND_CONFIG_MAP"
  }
  vpc_config {
    endpoint_private_access = true
    endpoint_public_access  = false
    subnet_ids              = [aws_subnet.eks_payments_01_a.id, aws_subnet.eks_payments_01_b.id, aws_subnet.eks_payments_01_c.id]
  }
}
resource "aws_eks_node_group" "eks_payments_01_primary" {
  cluster_name    = aws_eks_cluster.eks_payments_01.name
  node_group_name = "eks-payments-01-primary"
  node_role_arn   = "arn:aws:iam::111111111111:role/eks-payments-01-node-role"
  instance_types  = ["c6i.4xlarge"]
  scaling_config {
    desired_size = 16
    min_size     = 8
    max_size     = 32
  }
}
resource "aws_eks_addon" "eks_payments_01_pod_identity" {
  cluster_name  = aws_eks_cluster.eks_payments_01.name
  addon_name    = "eks-pod-identity-agent"
  addon_version = "v1.3.2-eksbuild.2"
}
