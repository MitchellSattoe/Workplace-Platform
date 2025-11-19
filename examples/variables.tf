variable "env" {
  type        = string
  description = "Set the environment for the Terraform project"

  validation {
    condition     = contains(["dev", "test", "acc", "prod"], var.env)
    error_message = "The environment must be one of: dev, test, acc, prod."
  }
}

variable "region" {
  type        = string
  description = "AWS Region"
  default     = "eu-central-1"
}

variable "jumbo_component" {
  description = "The component from Backstage"
  type        = string
  default     = ""
}