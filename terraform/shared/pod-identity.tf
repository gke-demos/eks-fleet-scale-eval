resource "aws_eks_pod_identity_association" "eks_payments_01_settlement_api" {
  cluster_name    = "eks-payments-01"
  namespace       = "payments"
  service_account = "settlement-api"
  role_arn        = "arn:aws:iam::111111111111:role/eks-payments-01-settlement-api-role"
}

resource "aws_eks_pod_identity_association" "eks_payments_01_invoice_worker" {
  cluster_name    = "eks-payments-01"
  namespace       = "billing"
  service_account = "invoice-worker"
  role_arn        = "arn:aws:iam::111111111111:role/eks-payments-01-invoice-worker-role"
}

resource "aws_eks_pod_identity_association" "eks_orders_01_checkout_orchestrator" {
  cluster_name    = "eks-orders-01"
  namespace       = "orders"
  service_account = "checkout-orchestrator"
  role_arn        = "arn:aws:iam::111111111111:role/eks-orders-01-checkout-orchestrator-role"
}

resource "aws_eks_pod_identity_association" "eks_catalog_01_media_sync" {
  cluster_name    = "eks-catalog-01"
  namespace       = "catalog"
  service_account = "media-sync"
  role_arn        = "arn:aws:iam::111111111111:role/eks-catalog-01-media-sync-role"
}

resource "aws_eks_pod_identity_association" "eks_auth_01_token_issuer" {
  cluster_name    = "eks-auth-01"
  namespace       = "identity"
  service_account = "token-issuer"
  role_arn        = "arn:aws:iam::111111111111:role/eks-auth-01-token-issuer-role"
}

resource "aws_eks_pod_identity_association" "eks_search_01_doc_ingester" {
  cluster_name    = "eks-search-01"
  namespace       = "indexing"
  service_account = "doc-ingester"
  role_arn        = "arn:aws:iam::111111111111:role/eks-search-01-doc-ingester-role"
}

resource "aws_eks_pod_identity_association" "eks_analytics_01_legacy_exporter" {
  cluster_name    = "eks-analytics-01"
  namespace       = "reports"
  service_account = "legacy-exporter"
  role_arn        = "arn:aws:iam::111111111111:role/eks-analytics-01-legacy-exporter-role"
}
