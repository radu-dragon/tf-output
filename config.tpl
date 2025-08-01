# Generated Configuration Template
# Environment: ${environment}
# Project: ${project_name}
# Execution ID: ${execution_id}
# Timestamp: ${timestamp}

[application]
name = "${configuration_name}"
port = ${configuration_port}
enabled = ${configuration_enabled}
protocols = [${join(", ", formatlist("\"%s\"", protocols))}]

[infrastructure]
region = "${region}"
instance_count = ${instance_count}
monitoring_enabled = ${monitoring_enabled}

[network]
allowed_cidrs = [${join(", ", formatlist("\"%s\"", allowed_cidrs))}]
vpc_cidr = "${vpc_cidr}"

[tags]
%{for key, value in merged_tags~}
${key} = "${value}"
%{endfor~}

[metadata]
generated_at = "${timestamp}"
execution_id = "${execution_id}"
project = "${project_name}"
environment = "${environment}"