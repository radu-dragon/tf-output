# locals.tf  
# Local values and computations

locals {
  # Timestamp and execution tracking
  timestamp    = formatdate("YYYY-MM-DD-hhmm", timestamp())
  execution_id = "${var.resource_prefix}-${var.project_name}-${var.environment}-${local.timestamp}"
  
  # Common naming patterns
  name_prefix = "${var.resource_prefix}-${var.environment}"
  
  # Computed values
  total_resources = var.instance_count * 2  # Simulate multiple resources per instance
  
  # Configuration computations
  config_data = {
    project         = var.project_name
    environment     = var.environment
    region          = var.region
    created_at      = local.timestamp
    execution_id    = local.execution_id
    resource_prefix = var.resource_prefix
    total_instances = var.instance_count
    monitoring      = var.enable_detailed_monitoring
  }
  
  # Tag combinations
  default_tags = {
    "Environment"    = var.environment
    "Project"        = var.project_name
    "ManagedBy"      = "Terraform"
    "Source"         = "Harness"
    "ExecutionId"    = local.execution_id
    "Timestamp"      = local.timestamp
    "ResourcePrefix" = var.resource_prefix
  }
  
  # Merge user tags with defaults
  merged_tags = merge(local.default_tags, var.tags)
  
  # Network calculations
  vpc_cidr = "10.0.0.0/16"
  subnet_cidrs = [
    for i in range(var.instance_count) : 
    cidrsubnet(local.vpc_cidr, 8, i + 1)
  ]
  
  # Security group rules simulation
  security_rules = [
    for port in [80, 443, 22] : {
      port        = port
      protocol    = "tcp"
      cidr_blocks = var.allowed_cidr_blocks
    }
  ]
  
  # Mock resource names
  resource_names = [
    for i in range(var.instance_count) : 
    "${local.name_prefix}-instance-${i + 1}"
  ]
  
  # Configuration validation
  is_production = var.environment == "prod"
  requires_monitoring = local.is_production || var.enable_detailed_monitoring
  
  # Complex computations
  deployment_config = {
    name             = "${local.name_prefix}-deployment"
    instance_count   = var.instance_count
    monitoring       = local.requires_monitoring
    security_enabled = local.is_production
    backup_enabled   = local.is_production
    
    # Nested configuration
    network = {
      vpc_cidr     = local.vpc_cidr
      subnet_cidrs = local.subnet_cidrs
      az_count     = min(var.instance_count, 3)
    }
    
    # Application configuration
    application = {
      name     = var.configuration.name
      port     = var.configuration.port
      enabled  = var.configuration.enabled
      protocols = var.configuration.protocols
      settings = var.configuration.settings
    }
  }
}