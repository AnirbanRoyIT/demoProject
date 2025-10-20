module "resource_group" {
    source = "../modules/ResourceGroup"
    resource_group_name = var.key_resource_group_name
    location = var.key_rg_location
    tags = {
    environment = "dev"
    owner       = "anirban"
    project     = "terraform-demo"
  }

}   