resource "aws_vpc" "eks_analytics_01" {
  cidr_block           = "10.50.0.0/16"
  enable_dns_hostnames = true
  enable_dns_support   = true
  tags = { Name = "eks-analytics-01-vpc" }
}

resource "aws_eks_cluster" "eks_analytics_01" {
  name     = "eks-analytics-01"
  version  = "1.32"
  role_arn = "arn:aws:iam::111111111111:role/eks-analytics-01-cluster-role"
  access_config {
    authentication_mode = "API_AND_CONFIG_MAP"
  }
  vpc_config {
    endpoint_private_access = true
    endpoint_public_access  = false
    subnet_ids              = [aws_subnet.eks_analytics_01_a.id, aws_subnet.eks_analytics_01_b.id, aws_subnet.eks_analytics_01_c.id]
  }
}
resource "aws_eks_node_group" "eks_analytics_01_primary" {
  cluster_name    = aws_eks_cluster.eks_analytics_01.name
  node_group_name = "eks-analytics-01-primary"
  node_role_arn   = "arn:aws:iam::111111111111:role/eks-analytics-01-node-role"
  instance_types  = ["r6i.2xlarge"]
  scaling_config {
    desired_size = 14
    min_size     = 7
    max_size     = 28
  }
}
resource "aws_eks_addon" "eks_analytics_01_pod_identity" {
  cluster_name  = aws_eks_cluster.eks_analytics_01.name
  addon_name    = "eks-pod-identity-agent"
  addon_version = "v1.3.2-eksbuild.2"
}
