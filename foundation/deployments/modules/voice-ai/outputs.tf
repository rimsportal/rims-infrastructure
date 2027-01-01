output "speech_account_name" {
  description = "Name of the Speech resource."
  value       = azurerm_cognitive_account.speech.name
}

output "model_account_name" {
  description = "Name of the Azure OpenAI resource that hosts the model."
  value       = azurerm_cognitive_account.model.name
}

output "app_settings" {
  description = "Settings the RIMS API needs to use these resources."
  sensitive   = true
  value = {
    SPEECH_KEY             = azurerm_cognitive_account.speech.primary_access_key
    SPEECH_STT_ENDPOINT    = "https://${azurerm_cognitive_account.speech.custom_subdomain_name}.cognitiveservices.azure.com/speechtotext/transcriptions:transcribe?api-version=2025-10-15"
    FOUNDRY_ENDPOINT       = "https://${azurerm_cognitive_account.model.custom_subdomain_name}.openai.azure.com/openai/v1/chat/completions"
    FOUNDRY_API_KEY        = azurerm_cognitive_account.model.primary_access_key
    FOUNDRY_API_KEY_HEADER = "api-key"
    FOUNDRY_MODEL          = azurerm_cognitive_deployment.chat.name
  }
}
