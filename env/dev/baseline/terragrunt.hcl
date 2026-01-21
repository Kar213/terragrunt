include {
    path = find_in_parent_folders()
}

terraform {
    source = "../../../modules/kubernetes-baseline"
}

inputs = {
  namespace   = "app-dev"
  environment = "dev"
}
