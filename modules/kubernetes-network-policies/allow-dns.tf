resource "kubernetes_network_policy_v1" "allow_dns" {
    metadata {
        name = "allow-dns"
        namespace = var.namespace
    }

    spec {
        pod_selector {}
        egress {
          to {
            namespace_selector {
              match_labels = {
                "kubernetes.io/metadata.name" = "kube-system"
              }
            }
          }

          ports {
            port     = 53
            protocol = "UDP"
          }
          ports {
            port     = 53
            protocol = "TCP"
          }

        }
        policy_types = ["Egress"]
        }
    }