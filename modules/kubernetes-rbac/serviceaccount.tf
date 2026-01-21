resource "kubernetes_service_account_v1" "app" {
    metadata {
        name      = "${var.app_name}-sa"
        namespace = var.namespace
    }
}