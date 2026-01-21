include {
    path = find_in_parent_folders()
}
terraform {
    source = "../../../modules/kubernetes-rbac"
}

inputs = {
    namespace = "app-dev" 
    app_name = "demo"
}