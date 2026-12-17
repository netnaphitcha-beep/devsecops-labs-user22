terraform {
  required_version = ">=1.10"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~>5.0" #major version 5.x มากกว่านี้ไม่ได้เช่น 6.x
    }
  }

  #backend for storing the terraform state
  backend "azurerm" {
    storage_account_name = "stdevsecopstfstate"
    container_name       = "tfstate-user22"
    key                  = "lab4.tfstate"
    use_azuread_auth     = true
  }
}