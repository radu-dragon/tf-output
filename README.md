# Terraform Test Configuration for Harness

A comprehensive Terraform configuration designed to test output consumption in Harness pipelines. This repository contains a well-structured Terraform setup that generates various types of outputs without requiring external cloud resources.

## 🎯 Purpose

This repository is specifically designed to test and validate Terraform output consumption in Harness CD pipelines. It helps identify the correct expression patterns for accessing Terraform Plan outputs in Harness.

## 📁 Repository Structure

```
.
├── main.tf                    # Main Terraform resources and logic
├── variables.tf               # Input variable definitions with validation
├── outputs.tf                 # Output value definitions
├── locals.tf                  # Local computed values
├── data.tf                    # Data sources and external data
├── providers.tf               # Provider requirements and configuration
├── config.tpl                 # Configuration template file  
├── README.md                  # This documentation
├── .gitignore                 # Git ignore patterns
├── terraform.tfvars.example   # Example variable values
├── terraform.tfvars           # Your actual variable values (git ignored)
├── terraform.tfstate          # Terraform state file (git ignored)
└── tmp/                       # Generated files directory (git ignored)
    ├── execution_details.json # Runtime execution metadata
    ├── generated_config.ini   # Generated configuration file
    ├── resource_arn.txt       # Mock AWS resource ARN
    ├── resource_id.txt        # Mock resource identifier
    ├── security_group_id.txt  # Mock security group ID
    ├── subnet_id.txt          # Mock subnet ID
    └── vpc_id.txt             # Mock VPC ID
```

## 🔧 Features

### Multiple Output Types
- **Strings**: Execution IDs, timestamps, resource names
- **Numbers**: Instance counts, port numbers
- **Booleans**: Feature flags, configuration states
- **Lists**: CIDR blocks, instance IDs, protocols
- **Maps**: Tags, configuration settings
- **Objects**: Complex nested configurations
- **Sensitive**: Masked outputs for testing

### Dynamic Generation
- Uses `local-exec` provisioners to generate runtime data
- Creates mock resource IDs using system commands
- Generates timestamps and unique identifiers
- No external API dependencies

### Realistic Testing
- Follows Terraform best practices and conventions
- Includes proper variable validation
- Uses multiple provider types (null, local, random, external, http)
- Generates complex nested data structures
- Compatible with Apple Silicon (darwin_arm64) and other platforms

## 🚀 Quick Start

### Prerequisites
- Terraform >= 1.0
- Harness account with CD module
- Git repository access from Harness

### Local Testing
1. Clone the repository:
   ```bash
   git clone <repository-url>
   cd terraform-harness-test
   ```

2. Copy the example variables file:
   ```bash
   cp terraform.tfvars.example terraform.tfvars
   ```

3. Initialize Terraform:
   ```bash
   terraform init
   ```

4. Plan the configuration:
   ```bash
   terraform plan
   ```

5. Apply (optional for local testing):
   ```bash
   terraform apply
   ```

### Harness Integration

1. **Create a Git Connector** in Harness pointing to this repository
2. **Create a Pipeline** with a Terraform Plan step
3. **Configure the step** to use this repository as the configuration source
4. **Add a Shell Script step** to test output consumption
5. **Run the pipeline** to test different output reference patterns

## 📊 Available Outputs

### Basic String Outputs
- `execution_id`: Unique execution identifier
- `environment`: Environment name
- `project_name`: Project name
- `region`: AWS region
- `timestamp`: Execution timestamp
- `resource_prefix`: Resource naming prefix

### Generated Resource IDs
- `generated_resource_id`: Mock resource ID
- `mock_security_group_id`: Mock security group ID
- `mock_subnet_id`: Mock subnet ID
- `mock_vpc_id`: Mock VPC ID
- `mock_resource_arn`: Mock AWS ARN

### Random Values
- `random_hex`: Random hexadecimal string
- `random_b64`: Random base64 string
- `random_string`: Random alphanumeric string
- `random_uuid`: Random UUID

### Complex Objects
- `execution_details`: Full execution metadata as JSON
- `full_config`: Complete configuration object
- `common_tags`: Merged tag map

### Lists and Arrays
- `allowed_cidr_blocks`: List of CIDR blocks
- `mock_instance_ids`: List of mock instance IDs
- `protocols`: List of protocols

### Boolean and Numeric
- `detailed_monitoring_enabled`: Boolean flag
- `configuration_enabled`: Configuration state
- `instance_count`: Number of instances
- `configuration_port`: Port number

## 🧪 Testing Output Consumption in Harness

### Expression Patterns to Test

```yaml
# Direct step reference
<+steps.TerraformPlan_Step.output.execution_id>

# Step group reference
<+stepGroup.Terraform_Group.steps.TerraformPlan_Step.output.execution_id>

# Execution context reference
<+execution.steps.Terraform_Group.steps.TerraformPlan_Step.output.execution_id>

# JSON plan file access
<+execution.steps.TerraformPlan_Step.plan.jsonFilePath>

# Human readable plan
<+terraformPlanHumanReadable."pipeline.stages.Stage.spec.execution.steps.Group.steps.Step.ProvisionerId_planHumanReadable">
```

### Sample Shell Script for Testing

```bash
#!/bin/bash
echo "Testing Terraform outputs..."

# Test basic outputs
echo "Execution ID: <+steps.TerraformPlan_Step.output.execution_id>"
echo "Environment: <+steps.TerraformPlan_Step.output.environment>"
echo "Timestamp: <+steps.TerraformPlan_Step.output.timestamp>"

# Test complex outputs
echo "Security Group: <+steps.TerraformPlan_Step.output.mock_security_group_id>"
echo "Random UUID: <+steps.TerraformPlan_Step.output.random_uuid>"

# Test boolean and numeric
echo "Monitoring Enabled: <+steps.TerraformPlan_Step.output.detailed_monitoring_enabled>"
echo "Instance Count: <+steps.TerraformPlan_Step.output.instance_count>"
```

## ⚙️ Configuration

### Variables

All variables are defined in `variables.tf` with:
- Descriptions and types
- Default values
- Validation rules
- Examples in `terraform.tfvars.example`

Key variables:
- `environment`: Environment name (dev, test, prod)
- `project_name`: Project identifier
- `region`: AWS region
- `instance_count`: Number of instances to simulate
- `configuration`: Complex configuration object

### Customization

1. **Copy the example file**:
   ```bash
   cp terraform.tfvars.example terraform.tfvars
   ```

2. **Edit variables** to match your testing needs

3. **Commit and push** changes (excluding terraform.tfvars)

## 🔍 Troubleshooting

### Common Issues

**Outputs showing as "null"**:
- Check step reference syntax
- Verify provisioner identifier matches
- Ensure Terraform Plan completed successfully

**Local-exec failures**:
- Verify delegate has required system tools (openssl, date)
- Check file permissions in working directory

**Provider initialization errors**:
- Run `terraform init` to download providers
- Check network connectivity from delegate

### Debug Steps

1. **Check Terraform Plan logs** for successful completion
2. **Verify outputs exist** in plan output
3. **Test different expression patterns** systematically
4. **Check file system** for generated temporary files

## 📝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test with Harness pipeline
5. Submit a pull request

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 🆘 Support

For issues related to:
- **Terraform configuration**: Open an issue in this repository
- **Harness integration**: Consult Harness documentation or support
- **Pipeline configuration**: Check Harness community forums

## 🔗 Related Links

- [Harness Terraform Documentation](https://developer.harness.io/docs/continuous-delivery/cd-infrastructure/terraform-infra/)
- [Terraform Documentation](https://www.terraform.io/docs)
- [Harness Expressions Documentation](https://developer.harness.io/docs/platform/variables-and-expressions/harness-variables/)

---

**Happy Testing!** 🚀

This configuration should help you identify the correct patterns for consuming Terraform outputs in your Harness pipelines.