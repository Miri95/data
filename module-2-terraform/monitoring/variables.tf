variable "environment" {
  description = "Deployment environment name"
  type        = string
  default     = "dev"
  validation {
    condition     = contains(["dev", "staging", "prod"], var.environment)
    error_message = "Environment must be one of: dev, staging, prod."
  }
}

variable "project_name" {
  description = "Project identifier"
  type        = string
  default     = "devops-monitoring"
  validation {
    condition     = can(regex("^[a-z0-9-]+$", var.project_name))
    error_message = "Project name must contain only lowercase letters, numbers, and hyphens."
  }
}

variable "resource_group_name" {
  description = "Name of the monitoring resource group"
  type        = string
  default     = "rg-monitoring"
  validation {
    condition     = can(regex("^[a-zA-Z0-9-]+$", var.resource_group_name))
    error_message = "Resource group name must contain only letters, numbers, and hyphens."
  }
}

variable "location" {
  description = "Azure region for monitoring resources"
  type        = string
  default     = "East US"
  validation {
    condition     = can(regex("^[a-zA-Z ]+$", var.location))
    error_message = "Location must be a valid Azure region name."
  }
}

variable "action_group_email" {
  description = "Primary email address for alert notifications"
  type        = string
  default     = "alerts@example.com"
  validation {
    condition     = can(regex("^[^@\\s]+@[^@\\s]+\\.[^@\\s]+$", var.action_group_email))
    error_message = "action_group_email must be a valid email address."
  }
}

variable "failed_request_threshold" {
  description = "Failed request threshold for App Insights metric alert"
  type        = number
  default     = 5
  validation {
    condition     = var.failed_request_threshold >= 1
    error_message = "failed_request_threshold must be at least 1."
  }
}

variable "metric_alert_severity" {
  description = "Severity for App Insights metric alerts"
  type        = number
  default     = 2
  validation {
    condition     = var.metric_alert_severity >= 0 && var.metric_alert_severity <= 4
    error_message = "metric_alert_severity must be between 0 and 4."
  }
}

variable "budget_amount" {
  description = "Monthly budget amount in subscription currency"
  type        = number
  default     = 1000
  validation {
    condition     = var.budget_amount > 0
    error_message = "budget_amount must be greater than zero."
  }
}

variable "budget_threshold_percent" {
  description = "Cost budget threshold percentage"
  type        = number
  default     = 80
  validation {
    condition     = var.budget_threshold_percent > 0 && var.budget_threshold_percent <= 100
    error_message = "budget_threshold_percent must be between 1 and 100."
  }
}

variable "budget_contact_emails" {
  description = "Email addresses to receive budget alerts"
  type        = list(string)
  default     = ["alerts@example.com"]
}

variable "log_analytics_retention_days" {
  description = "Retention days for Log Analytics workspace"
  type        = number
  default     = 30
  validation {
    condition     = var.log_analytics_retention_days > 0
    error_message = "log_analytics_retention_days must be greater than zero."
  }
}

variable "diagnostic_retention_days" {
  description = "Retention days for diagnostic logs and metrics"
  type        = number
  default     = 30
  validation {
    condition     = var.diagnostic_retention_days > 0
    error_message = "diagnostic_retention_days must be greater than zero."
  }
}

variable "diagnostic_settings" {
  description = "Diagnostic settings configuration for target resources"
  type = list(object({
    name            = string
    resource_id     = string
    log_categories  = list(string)
    metric_categories = list(string)
  }))
  default = []
}

variable "owner" {
  description = "Owner of the monitoring resources"
  type        = string
  default     = "DevOps Team"
}

variable "cost_center" {
  description = "Cost center tag value"
  type        = string
  default     = "Engineering"
}
