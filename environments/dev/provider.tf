terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.52.0"
    }
  }
  backend "azurerm" {
    resource_group_name  = "rg-tfstate"
    storage_account_name = "stgtfstate232104"
    container_name       = "tfstate-container"
    key                  = "terraform.tfstate"
    subscription_id      = "0fed9206-7606-41d6-bea8-83033d2b432f"
  }
}

provider "azurerm" {
  features {}
  subscription_id = "0fed9206-7606-41d6-bea8-83033d2b432f"
}