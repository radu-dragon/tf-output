# outputs.tf
# Output values that can be consumed by Harness

# Basic string outputs
output "execution_id" {
  description = "Unique execution identifier"
  value       = local.execution_id
}

output "environment" {
  description = "Environment name"
  value       = var.environment
}

output "project_name" {
  description = "Project name"
  value       = var.project_name
}

output "region" {
  description = "AWS region"
  value       = var.region
}

output "timestamp" {
  description = "Execution timestamp"
  value       = local.timestamp
}

output "resource_prefix" {
  description = "Resource prefix used"
  value       = var.resource_prefix
}

# Generated resource IDs (from local-exec)
output "generated_resource_id" {
  description = "Mock resource ID generated at runtime"
  value       = trimspace(data.local_file.resource_id.content)
}

output "mock_security_group_id" {
  description = "Mock security group ID"
  value       = trimspace(data.local_file.security_group_id.content)
}

output "mock_subnet_id" {
  description = "Mock subnet ID"
  value       = trimspace(data.local_file.subnet_id.content)
}

output "mock_vpc_id" {
  description = "Mock VPC ID"
  value       = trimspace(data.local_file.vpc_id.content)
}

output "mock_resource_arn" {
  description = "Mock resource ARN"
  value       = trimspace(data.local_file.resource_arn.content)
}

# Random resource outputs
output "random_hex" {
  description = "Random hex value"
  value       = random_id.test_id.hex
}

output "random_b64" {
  description = "Random base64 value"  
  value       = random_id.test_id.b64_url
}

output "random_string" {
  description = "Random string value"
  value       = random_string.test_string.result
}

output "random_uuid" {
  description = "Random UUID value"
  value       = random_uuid.test_uuid.result
}

# Complex object outputs
output "execution_details" {
  description = "Full execution details as JSON object"
  value       = jsondecode(data.local_file.execution_details.content)
}

output "full_config" {
  description = "Complete configuration data"
  value = {
    execution_id         = local.execution_id
    environment          = var.environment
    project_name         = var.project_name
    region              = var.region
    timestamp           = local.timestamp
    resource_prefix     = var.resource_prefix
    instance_count      = var.instance_count
    resource_id         = trimspace(data.local_file.resource_id.content)
    security_group      = trimspace(data.local_file.security_group_id.content)
    subnet_id           = trimspace(data.local_file.subnet_id.content)
    vpc_id              = trimspace(data.local_file.vpc_id.content)
    resource_arn        = trimspace(data.local_file.resource_arn.content)
    random_hex          = random_id.test_id.hex
    random_string       = random_string.test_string.result
    random_uuid         = random_uuid.test_uuid.result
  }
}

# List outputs
output "allowed_cidr_blocks" {
  description = "List of allowed CIDR blocks"
  value       = var.allowed_cidr_blocks
}

output "mock_instance_ids" {
  description = "List of mock instance IDs"
  value = [
    for i in range(var.instance_count) : 
    "i-${substr(md5("${local.execution_id}-${i}"), 0, 17)}"
  ]
}

output "protocols" {
  description = "List of protocols from configuration"
  value       = var.configuration.protocols
}

# Map outputs
output "common_tags" {
  description = "Common tags applied to resources"
  value = merge(var.tags, {
    "ExecutionId" = local.execution_id
    "Timestamp"   = local.timestamp
    "Project"     = var.project_name
  })
}

output "configuration_settings" {
  description = "Configuration settings map"
  value       = var.configuration.settings
}

# Boolean outputs
output "detailed_monitoring_enabled" {
  description = "Whether detailed monitoring is enabled"
  value       = var.enable_detailed_monitoring
}

output "configuration_enabled" {
  description = "Whether configuration is enabled"
  value       = var.configuration.enabled
}

# Number outputs
output "instance_count" {
  description = "Number of instances configured"  
  value       = var.instance_count
}

output "configuration_port" {
  description = "Port from configuration"
  value       = var.configuration.port
}

# Sensitive outputs (for testing)
output "sensitive_token" {
  description = "Sensitive token value"
  value       = "token-${random_string.test_string.result}"
  sensitive   = true
}