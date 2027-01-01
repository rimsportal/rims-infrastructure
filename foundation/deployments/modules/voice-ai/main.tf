# Azure AI for Field Boy voice expense entry: speech-to-text in one region and a
# small chat model, which turns the text into expense lines, in another.

resource "azurerm_cognitive_account" "speech" {
  name                  = var.voice_ai.speech_account_name
  location              = var.voice_ai.speech_location
  resource_group_name   = var.resource_group_name
  kind                  = "SpeechServices"
  sku_name              = "S0"
  custom_subdomain_name = var.voice_ai.speech_account_name
  tags                  = var.tags
}

resource "azurerm_cognitive_account" "model" {
  name                  = var.voice_ai.model_account_name
  location              = var.voice_ai.model_location
  resource_group_name   = var.resource_group_name
  kind                  = "OpenAI"
  sku_name              = "S0"
  custom_subdomain_name = var.voice_ai.model_account_name
  tags                  = var.tags
}

resource "azurerm_cognitive_deployment" "chat" {
  name                 = var.voice_ai.deployment_name
  cognitive_account_id = azurerm_cognitive_account.model.id

  model {
    format  = "OpenAI"
    name    = var.voice_ai.model_name
    version = var.voice_ai.model_version
  }

  scale {
    type     = "GlobalStandard"
    capacity = var.voice_ai.capacity
  }
}
