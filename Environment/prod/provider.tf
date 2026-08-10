terraform {
  #   backend "azurerm" {
  #       storage_account_name = "gemynixkastorageaccount"
  #       resource_group_name = "rg-prod-gemynix"
  #       container_name = "prodgemynix"
  #       key = "gemynix.key.tfstate"

  #   }
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "5.0.0"
    }

  }
}
provider "azurerm" {


  features {}
}