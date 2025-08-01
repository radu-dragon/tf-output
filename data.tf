# data.tf
# Data sources for external information

# Data sources to read the generated files from local-exec
data "local_file" "execution_details" {
  filename   = "./tmp/execution_details.json"
  depends_on = [null_resource.generate_outputs]
}

data "local_file" "resource_id" {
  filename   = "./tmp/resource_id.txt"
  depends_on = [null_resource.generate_outputs]
}

data "local_file" "security_group_id" {
  filename   = "./tmp/security_group_id.txt"
  depends_on = [null_resource.generate_outputs]
}

data "local_file" "subnet_id" {
  filename   = "./tmp/subnet_id.txt"
  depends_on = [null_resource.generate_outputs]
}

data "local_file" "vpc_id" {
  filename   = "./tmp/vpc_id.txt"
  depends_on = [null_resource.generate_outputs]
}

data "local_file" "resource_arn" {
  filename   = "./tmp/resource_arn.txt"
  depends_on = [null_resource.generate_outputs]
}

# External data source to get current system information
data "external" "system_info" {
  program = ["bash", "-c", <<-EOT
    echo '{
      "current_user": "'$(whoami)'",
      "hostname": "'$(hostname)'",
      "os": "'$(uname -s)'",
      "arch": "'$(uname -m)'",
      "timestamp": "'$(date -u +%Y-%m-%dT%H:%M:%SZ)'",
      "unix_timestamp": "'$(date +%s)'"
    }'
  EOT
  ]
}

# HTTP data source to get external IP (optional, may not work in all environments)
data "http" "external_ip" {
  url = "https://api.ipify.org?format=json"
  
  # Request headers
  request_headers = {
    Accept = "application/json"
  }
  
  # Handle potential failures gracefully
  lifecycle {
    postcondition {
      condition     = self.status_code == 200
      error_message = "Failed to fetch external IP"
    }
  }
}

# Local file for storing computed configuration using templatefile function
resource "local_file" "generated_config" {
  content = templatefile("${path.module}/config.tpl", {
    environment           = var.environment
    project_name         = var.project_name
    execution_id         = local.execution_id
    timestamp            = local.timestamp
    configuration_name   = var.configuration.name
    configuration_port   = var.configuration.port
    configuration_enabled = var.configuration.enabled
    protocols            = var.configuration.protocols
    region               = var.region
    instance_count       = var.instance_count
    monitoring_enabled   = var.enable_detailed_monitoring
    allowed_cidrs        = var.allowed_cidr_blocks
    vpc_cidr            = local.vpc_cidr
    merged_tags         = local.merged_tags
  })
  filename = "./tmp/generated_config.ini"
  
  depends_on = [null_resource.generate_outputs]
}