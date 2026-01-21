include {
  path = find_in_parent_folders()
}

terraform {
  source = "../../../modules/kubernetes-network-policies"
}

inputs = {
  namespace = "app-dev"
}
