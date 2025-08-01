# main.tf
# Main Terraform configuration for testing outputs

# Null resource to generate dynamic data using local-exec
resource "null_resource" "generate_outputs" {
  # Triggers ensure this runs every time
  triggers = {
    always_run = timestamp()
  }

  # Generate various outputs using local commands
  provisioner "local-exec" {
    command = <<-EOT
      echo "Generating test outputs for ${var.environment} environment..."
      echo "Project: ${var.project_name}"
      echo "Execution ID: ${local.execution_id}"
      echo "Timestamp: ${local.timestamp}"
      
      # Create a temporary directory for outputs
      mkdir -p ./tmp
      
      # Generate execution details JSON
      echo "{
        \"execution_id\": \"${local.execution_id}\",
        \"environment\": \"${var.environment}\",
        \"timestamp\": \"${local.timestamp}\",
        \"project\": \"${var.project_name}\",
        \"random_id\": \"$(date +%s)\",
        \"hostname\": \"$(hostname)\",
        \"user\": \"$(whoami)\",
        \"working_dir\": \"$(pwd)\"
      }" > ./tmp/execution_details.json
      
      # Generate mock resource IDs
      echo "resource-$(date +%s)" > ./tmp/resource_id.txt
      echo "sg-$(openssl rand -hex 8)" > ./tmp/security_group_id.txt
      echo "subnet-$(openssl rand -hex 8)" > ./tmp/subnet_id.txt
      echo "vpc-$(openssl rand -hex 8)" > ./tmp/vpc_id.txt
      
      # Generate mock ARN
      echo "arn:aws:ec2:us-east-1:123456789012:security-group/sg-$(openssl rand -hex 8)" > ./tmp/resource_arn.txt
      
      echo "Output generation completed successfully!"
    EOT
  }

  # Optional: Run on destroy as well to clean up
  provisioner "local-exec" {
    when    = destroy
    command = "rm -rf ./tmp || true"
  }
}

# Random resources for additional testing
resource "random_id" "test_id" {
  byte_length = 8
}

resource "random_string" "test_string" {
  length  = 16
  special = false
  upper   = true
}

resource "random_uuid" "test_uuid" {
}