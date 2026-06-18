# Environment Configuration
variable "environment" {
  description = "Environment name (dev, staging, prod)"
  type        = string
  default     = "dev"
  validation {
    condition     = contains(["dev", "staging", "prod"], var.environment)
    error_message = "Environment must be one of: dev, staging, prod."
  }
}

variable "project_name" {
  description = "Name of the project"
  type        = string
  default     = "devops-demo"
  validation {
    condition     = can(regex("^[a-z0-9-]+$", var.project_name))
    error_message = "Project name must contain only lowercase letters, numbers, and hyphens."
  }
}

variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
  default     = "rg-devops-demo"
  validation {
    condition     = can(regex("^[a-zA-Z0-9-]+$", var.resource_group_name))
    error_message = "Resource group name must contain only letters, numbers, and hyphens."
  }
}

variable "location" {
  description = "Azure region for resources"
  type        = string
  default     = "East US"
  validation {
    condition     = can(regex("^[a-zA-Z ]+$", var.location))
    error_message = "Location must be a valid Azure region name."
  }
}

# Network Configuration
variable "vnet_address_space" {
  description = "CIDR block for the virtual network"
  type        = string
  default     = "10.0.0.0/16"
  validation {
    condition     = can(cidrhost(var.vnet_address_space, 0))
    error_message = "vnet_address_space must be a valid CIDR block."
  }
}

variable "public_subnet_prefix" {
  description = "CIDR block for the public subnet"
  type        = string
  default     = "10.0.1.0/24"
  validation {
    condition     = can(cidrhost(var.public_subnet_prefix, 0))
    error_message = "public_subnet_prefix must be a valid CIDR block."
  }
}

variable "private_subnet_prefix" {
  description = "CIDR block for the private subnet"
  type        = string
  default     = "10.0.2.0/24"
  validation {
    condition     = can(cidrhost(var.private_subnet_prefix, 0))
    error_message = "private_subnet_prefix must be a valid CIDR block."
  }
}

variable "appgw_subnet_prefix" {
  description = "CIDR block for the Application Gateway subnet"
  type        = string
  default     = "10.0.3.0/24"
  validation {
    condition     = can(cidrhost(var.appgw_subnet_prefix, 0))
    error_message = "appgw_subnet_prefix must be a valid CIDR block."
  }
}

# Application Gateway Configuration
variable "app_gateway_sku" {
  description = "SKU tier for the Application Gateway"
  type        = string
  default     = "Standard_v2"
  validation {
    condition     = contains(["Standard_v2", "WAF_v2"], var.app_gateway_sku)
    error_message = "app_gateway_sku must be Standard_v2 or WAF_v2."
  }
}

variable "app_gateway_capacity" {
  description = "Instance capacity for the Application Gateway"
  type        = number
  default     = 2
  validation {
    condition     = var.app_gateway_capacity > 0
    error_message = "app_gateway_capacity must be greater than zero."
  }
}

# App Service Configuration
variable "app_service_plan_tier" {
  description = "App Service Plan tier"
  type        = string
  default     = "PremiumV2"
  validation {
    condition     = contains(["Basic", "Standard", "PremiumV2", "PremiumV3"], var.app_service_plan_tier)
    error_message = "app_service_plan_tier must be one of Basic, Standard, PremiumV2, PremiumV3."
  }
}

variable "app_service_plan_size" {
  description = "App Service Plan size"
  type        = string
  default     = "P1v2"
  validation {
    condition     = can(regex("^[A-Za-z0-9]+$", var.app_service_plan_size))
    error_message = "app_service_plan_size must be a valid App Service SKU size."
  }
}

variable "app_service_plan_capacity" {
  description = "Instance count for the App Service Plan"
  type        = number
  default     = 1
  validation {
    condition     = var.app_service_plan_capacity > 0
    error_message = "app_service_plan_capacity must be greater than zero."
  }
}

variable "app_service_runtime" {
  description = "App Service runtime stack"
  type        = string
  default     = "NODE|18-lts"
}

# Storage Configuration
variable "storage_account_tier" {
  description = "Storage account performance tier"
  type        = string
  default     = "Standard"
  validation {
    condition     = contains(["Standard", "Premium"], var.storage_account_tier)
    error_message = "storage_account_tier must be Standard or Premium."
  }
}

variable "storage_replication_type" {
  description = "Storage account replication type"
  type        = string
  default     = "LRS"
  validation {
    condition     = contains(["LRS", "GRS", "ZRS", "RAGRS"], var.storage_replication_type)
    error_message = "storage_replication_type must be a valid Azure replication type."
  }
}

variable "storage_container_name" {
  description = "Storage container name for application data"
  type        = string
  default     = "appdata"
  validation {
    condition     = can(regex("^[a-z0-9-]{3,63}$", var.storage_container_name))
    error_message = "storage_container_name must be 3-63 lowercase letters, numbers, or hyphens."
  }
}

# Monitoring Configuration
variable "log_analytics_retention_days" {
  description = "Retention period for Log Analytics workspace"
  type        = number
  default     = 30
  validation {
    condition     = var.log_analytics_retention_days > 0
    error_message = "log_analytics_retention_days must be greater than zero."
  }
}

# Tagging Configuration
variable "owner" {
  description = "Owner of the resources"
  type        = string
  default     = "DevOps Team"
}

variable "cost_center" {
  description = "Cost center for billing"
  type        = string
  default     = "Engineering"
}
