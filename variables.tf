variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "eu-central-1"
}

variable "stage_name" {
  description = "API Gateway deployment stage name"
  type        = string
  default     = "v1"
}

variable "alert_email" {
  description = "Email address for SNS alerts"
  type        = string
  sensitive   = true
}

variable "monitored_lambdas" {
  description = "Map of Lambda functions to monitor"
  type = map(object({
    function_name = string
    arn          = string
  }))
  default = {}
}

variable "billing_threshold" {
  description = "Billing threshold in USD"
  type        = number
  default     = 1
}

variable "slack_webhook_url" {
  description = "Slack Incoming Webhook URL"
  type        = string
  sensitive   = true
}