terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.72.0"
    }
  }
}

provider "azurerm" {
  features {}
  subscription_id = "8b4e8127-90ee-4601-a0f9-6b128daad6d2"
  tenant_id       = "72f97ec2-539d-4a39-b854-e4d59c9b8887"

}