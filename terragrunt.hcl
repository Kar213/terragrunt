remote_state {
    backend = "local"
    config = {
        path = "${path_relative_to_include()}/terraform.tfstate"
    }
}

generate "provider" {
  path      = "provider.tf"
  if_exists = "overwrite"
  contents  = <<EOF
provider "kubernetes" {
  config_path    = "~/.kube/config"
}
EOF
}
