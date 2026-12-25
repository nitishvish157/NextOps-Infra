terraform {
  backend "azurerm" {
    resource_group_name  = "NextOps-RG-Storage"
    storage_account_name = "nextopsstorageacc"
    container_name       = "nextops-infra-prod"
    key                  = "dev.terraform.tfstate"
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