resource "kubernetes_role_v1" "app" {
    metadata {
        name = "${var.app_name}-role"
        namespace = var.namespace
    }

    rule {
        api_groups = [""]
        resources = ["pods"]
        verbs     = ["get", "list"]
    }
}