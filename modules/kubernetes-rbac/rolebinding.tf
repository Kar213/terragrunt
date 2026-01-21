resource "kubernetes_role_binding_v1" "app" {
    metadata {
        name = "${var.app_name}-rolebinding"
        namespace = var.namespace
    }

    role_ref {
        api_group = "rbac.authorization.k8s.io"
        kind = "Role"
        name =  kubernetes_role_v1.app.metadata[0].name
    }

    subject {
      kind = "ServiceAccount"
      name = kubernetes_service_account_v1.app.metadata[0].name
      namespace = var.namespace
    }
}