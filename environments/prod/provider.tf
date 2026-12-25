terraform {
  backend "azurerm" {
    resource_group_name  = "nitish-rg-for-storage"
    storage_account_name = "nitishstorageaccount114"
    container_name       = "nextops-infra-prod"
    key                  = "prod.terraform.tfstate"
  }
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 5.0"
    }
  }
}

provider "azurerm" {
  features {}
}