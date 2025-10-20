terraform {
  backend "azurerm" {
    storage_account_name = "terraformx123"
    container_name       = "terraform"
    key                  = "terraform1.tfstate"

  }
}
terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.47.0"
    }
  }
}

provider "azurerm" {
  features {}

}