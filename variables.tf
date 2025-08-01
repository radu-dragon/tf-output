# variables.tf
# Input variables for the Terraform configuration

variable "environment" {
  description = "Environment name (e.g., dev, test, prod)"
  type        = string
  default     = "test"
  
  validation {
    condition     = contains(["dev", "test", "qa", "staging", "prod"], var.environment)
    error_message = "Environment must be one of: dev, test, qa, staging, prod."
  }
}

variable "project_name" {
  description = "Name of the project"
  type        = string
  default     = "harness-test"
  
  validation {
    condition     = length(var.project_name) > 0 && length(var.project_name) <= 50
    error_message = "Project name must be between 1 and 50 characters."
  }
}

variable "region" {
  description = "AWS region for resource placement"
  type        = string
  default     = "us-east-1"
}

variable "tags" {
  description = "Common tags to apply to all resources"
  type        = map(string)
  default = {
    "ManagedBy"   = "Terraform"
    "Source"      = "Harness"
    "Environment" = "test"
  }
}

variable "enable_detailed_monitoring" {
  description = "Enable detailed monitoring for resources"
  type        = bool
  default     = false
}

variable "resource_prefix" {
  description = "Prefix for all resource names"
  type        = string
  default     = "harness"
  
  validation {
    condition     = can(regex("^[a-zA-Z][a-zA-Z0-9-]*$", var.resource_prefix))
    error_message = "Resource prefix must start with a letter and contain only letters, numbers, and hyphens."
  }
}

variable "instance_count" {
  description = "Number of instances to simulate"
  type        = number
  default     = 2
  
  validation {
    condition     = var.instance_count >= 1 && var.instance_count <= 10
    error_message = "Instance count must be between 1 and 10."
  }
}

variable "allowed_cidr_blocks" {
  description = "List of CIDR blocks allowed for access"
  type        = list(string)
  default     = ["10.0.0.0/16", "172.16.0.0/12"]
  
  validation {
    condition     = length(var.allowed_cidr_blocks) > 0
    error_message = "At least one CIDR block must be specified."
  }
}

variable "configuration" {
  description = "Complex configuration object"
  type = object({
    enabled     = bool
    name        = string
    port        = number
    protocols   = list(string)
    settings    = map(string)
  })
  default = {
    enabled   = true
    name      = "default-config"
    port      = 8080
    protocols = ["HTTP", "HTTPS"]
    settings = {
      "timeout"     = "30s"
      "retries"     = "3"
      "buffer_size" = "1024"
    }
  }
}