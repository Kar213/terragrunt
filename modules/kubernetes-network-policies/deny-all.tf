resource "kubernetes_network_policy_v1" "deny_all" {
    metadata {
        name = "default-deny-all"
        namespace = var.namespace
    }
    
    spec {
        pod_selector {}
        policy_types = [
            "Ingress",
            "Egress"
        ]
    }
}