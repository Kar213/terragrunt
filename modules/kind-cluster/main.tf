resource "null_resource" "kind_cluster" {
    provisioner "local-exec" {
        command = <<EOT
kind create cluster --name ${var.cluster_name} --config ${path.module}/kind-config.yaml
EOT
    }

    triggers = { 
        cluster_name = var.cluster_name
    }
}