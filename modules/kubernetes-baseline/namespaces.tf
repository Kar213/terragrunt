resource "kubernetes_namespace_v1" "app" {
  metadata {
    name = var.namespace
    labels = {
      environment = var.environment
      "pod-security.kubernetes.io/enforce" = "restricted"
    }
  }
}
