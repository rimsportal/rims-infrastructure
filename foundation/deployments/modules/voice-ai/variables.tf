variable "resource_group_name" {
  description = "Resource group that holds the AI resources."
  type        = string
}

variable "tags" {
  description = "Tags applied to the AI resources."
  type        = map(string)
}

variable "voice_ai" {
  description = "Speech and chat model configuration for voice expense entry."
  type = object({
    speech_account_name = string
    speech_location     = string
    model_account_name  = string
    model_location      = string
    deployment_name     = string
    model_name          = string
    model_version       = string
    capacity            = number # thousands of tokens per minute
  })
}
