resource "azurerm_resource_group" "webapp_rg" {
  name     = "me-webapp-rg"
  location = "westeurope"
}

resource "azurerm_resource_group" "function_rg" {
  name     = "me-functionapp-rg"
  location = "westeurope"
}

resource "azurerm_service_plan" "webapp_plan" {
  name                = "me-webapp-plan"
  location            = azurerm_resource_group.webapp_rg.location
  resource_group_name = azurerm_resource_group.webapp_rg.name
  os_type             = "Linux"
  sku_name            = "B1"
}

resource "azurerm_linux_web_app" "webapp" {
  name                = "me-webapp-service"
  location            = azurerm_resource_group.webapp_rg.location
  resource_group_name = azurerm_resource_group.webapp_rg.name
  service_plan_id     = azurerm_service_plan.webapp_plan.id

  site_config {
    always_on = true
    application_stack {
      dotnet_version = "8.0"
    }
  }
  app_settings = {
    "FunctionApp_BaseUrl" = "https://${azurerm_linux_function_app.functionapp.default_hostname}"
  }
}

resource "azurerm_storage_account" "function_sa" {
  name                     = "mewebappfuncsa${substr(md5(azurerm_resource_group.function_rg.name), 0, 6)}"
  resource_group_name      = azurerm_resource_group.function_rg.name
  location                 = azurerm_resource_group.function_rg.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
  min_tls_version          = "TLS1_2"
}

resource "azurerm_service_plan" "function_plan" {
  name                = "me-func-plan"
  location            = azurerm_resource_group.function_rg.location
  resource_group_name = azurerm_resource_group.function_rg.name
  os_type             = "Linux"
  sku_name            = "Y1"
}

resource "azurerm_linux_function_app" "functionapp" {
  name                       = "me-functionapp-service"
  location                   = azurerm_resource_group.function_rg.location
  resource_group_name        = azurerm_resource_group.function_rg.name
  service_plan_id            = azurerm_service_plan.function_plan.id
  storage_account_name       = azurerm_storage_account.function_sa.name
  storage_account_access_key = azurerm_storage_account.function_sa.primary_access_key

  site_config {
    application_stack {
      dotnet_version = "8.0"
    }
  }
}