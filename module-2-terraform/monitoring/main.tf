terraform {
  required_version = ">= 1.5.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.0"
    }
  }
}

provider "azurerm" {
  features {}
}

data "azurerm_client_config" "current" {}
data "azurerm_subscription" "current" {}

locals {
  resource_prefix            = "${var.environment}-${var.project_name}"
  log_analytics_workspace_name = "law-${local.resource_prefix}"
  application_insights_name  = "ai-${local.resource_prefix}"
  action_group_name          = "ag-${local.resource_prefix}"
  budget_name                = "budget-${local.resource_prefix}"
  common_tags = {
    Environment = var.environment
    Project     = var.project_name
    Owner       = var.owner
    CostCenter  = var.cost_center
    CreatedBy   = "Terraform"
    CreatedAt   = timestamp()
  }
}

resource "azurerm_resource_group" "main" {
  name     = var.resource_group_name
  location = var.location
  tags     = local.common_tags
}

resource "azurerm_log_analytics_workspace" "main" {
  name                = local.log_analytics_workspace_name
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name
  sku                 = "PerGB2018"
  retention_in_days   = var.log_analytics_retention_days
  tags                = local.common_tags
}

resource "azurerm_application_insights" "main" {
  name                = local.application_insights_name
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name
  application_type    = "web"
  workspace_id        = azurerm_log_analytics_workspace.main.workspace_id
  tags                = local.common_tags
}

resource "azurerm_monitor_action_group" "main" {
  name                = local.action_group_name
  resource_group_name = azurerm_resource_group.main.name
  short_name          = substr(local.action_group_name, 0, 12)

  email_receiver {
    name                    = "alerts-email"
    email_address           = var.action_group_email
    use_common_alert_schema = true
  }

  tags = local.common_tags
}

resource "azurerm_monitor_activity_log_alert" "resource_deletion" {
  name                = "activity-log-alert-${local.resource_prefix}"
  resource_group_name = azurerm_resource_group.main.name
  scopes              = [data.azurerm_subscription.current.id]
  description         = "Alert when a resource group delete operation occurs."
  enabled             = true

  action {
    action_group_id = azurerm_monitor_action_group.main.id
  }

  criteria {
    category        = "Administrative"
    operation_name  = "Microsoft.Resources/subscriptions/resourceGroups/delete"
    level           = "Error"
  }
}

resource "azurerm_monitor_metric_alert" "app_insights_failure_rate" {
  name                = "metric-alert-${local.resource_prefix}"
  resource_group_name = azurerm_resource_group.main.name
  scopes              = [azurerm_application_insights.main.id]
  description         = "Alert when failed Application Insights requests exceed the threshold."
  severity            = var.metric_alert_severity
  enabled             = true
  frequency           = "PT5M"
  window_size         = "PT5M"

  action {
    action_group_id = azurerm_monitor_action_group.main.id
  }

  criteria {
    metric_namespace = "microsoft.insights/components"
    metric_name      = "requests/failed"
    aggregation      = "Total"
    operator         = "GreaterThan"
    threshold        = var.failed_request_threshold
  }
}

resource "azurerm_monitor_diagnostic_setting" "settings" {
  for_each = { for setting in var.diagnostic_settings : setting.name => setting }

  name                       = each.value.name
  target_resource_id         = each.value.resource_id
  log_analytics_workspace_id = azurerm_log_analytics_workspace.main.id

  dynamic "enabled_log" {
    for_each = each.value.log_categories
    content {
      category = enabled_log.value
    }
  }

  dynamic "metric" {
    for_each = each.value.metric_categories
    content {
      category = metric.value
      enabled  = true
    }
  }
}

resource "azurerm_consumption_budget_subscription" "main" {
  name            = local.budget_name
  subscription_id = data.azurerm_subscription.current.subscription_id
  amount          = var.budget_amount
  time_grain      = "Monthly"

  time_period {
    start_date = formatdate("YYYY-MM-01", timestamp())
  }

  filter {
    tag {
      name   = "Environment"
      values = [var.environment]
    }
  }

  notification {
    enabled         = true
    operator        = "GreaterThan"
    threshold       = var.budget_threshold_percent
    threshold_type  = "Percentage"
    contact_emails  = var.budget_contact_emails
  }
}
