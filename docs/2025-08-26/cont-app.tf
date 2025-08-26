provider "azurerm" {
  features {}
}

resource "azurerm_resource_group" "example" {
  name     = "example-resources"
  location = "West Europe"
}

resource "azurerm_container_app_environment" "example" {
  name                = "example-env"
  resource_group_name = azurerm_resource_group.example.name
  location            = azurerm_resource_group.example.location

  # Log Analytics workspace config or other environment properties go here
}

resource "azurerm_container_app" "example" {
  name                = "example-app"
  resource_group_name = azurerm_resource_group.example.name
  location            = azurerm_resource_group.example.location
  container_app_environment_id = azurerm_container_app_environment.example.id
  revision_mode = "Single"

  template {
    container {
      name   = "mycontainer"
      image  = "mcr.microsoft.com/azuredocs/containerapps-helloworld:latest"
      cpu    = 0.5
      memory = "1.0Gi"
      env {
        name  = "ENV_VAR_NAME"
        value = "value"
      }
    }
  }

  scale {
    min_replicas = 1
    max_replicas = 3
    rule {
      name = "http"
      http {
        metadata = {
          concurrentRequests = "50"
        }
      }
    }
  }

  dapr {
    app_id  = "example-app-id"
    enabled = false
  }
}
