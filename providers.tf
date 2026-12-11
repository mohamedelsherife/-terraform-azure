# providers.tf
# Configures the Azure provider for Terraform
terraform {
  required_version = ">= 1.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.0"
    }
  }

  # REMOTE STATE BACKEND
  backend "azurerm" {
    resource_group_name  = "terraform-state-rg"
    storage_account_name = "tfstatecloudscale5882"
    container_name       = "tfstate"
    key                  = "lab8.tfstate" # ← NOT project2.tfstate!
  }
}

provider "azurerm" {
  features {}
}