# providers.tf
# Provider configurations and requirements

terraform {
  required_version = ">= 1.0"
  
  required_providers {
    null = {
      source  = "hashicorp/null"
      version = "~> 3.2"
    }
    
    local = {
      source  = "hashicorp/local"
      version = "~> 2.4"
    }
    
    random = {
      source  = "hashicorp/random"
      version = "~> 3.6"
    }
    
    external = {
      source  = "hashicorp/external"
      version = "~> 2.3"
    }
    
    http = {
      source  = "hashicorp/http"
      version = "~> 3.4"
    }
  }
}

# Configure providers
provider "null" {
  # Null provider doesn't require configuration
}

provider "local" {
  # Local provider doesn't require configuration  
}

provider "random" {
  # Random provider doesn't require configuration
}

provider "external" {
  # External provider doesn't require configuration
}

provider "http" {
  # HTTP provider doesn't require configuration
}