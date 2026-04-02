output "courses_table_name" {
  value = module.dynamodb.courses_table_name
}

output "authors_table_name" {
  value = module.dynamodb.authors_table_name
}

output "api_gateway_url" {
  description = "Base URL of the deployed API"
  value       = aws_api_gateway_stage.this.invoke_url
}

output "sns_topic_arn" {
  description = "ARN of SNS topic for alerts"
  value       = aws_sns_topic.alerts.arn
}

output "sns_topic_name" {
  description = "Name of SNS topic for alerts"
  value       = aws_sns_topic.alerts.name
}

output "cloudwatch_error_alarms" {
  description = "Names of CloudWatch error alarms"
  value       = [for k, v in aws_cloudwatch_metric_alarm.lambda_errors : v.alarm_name]
}

output "cloudwatch_alarms" {
  description = "Names of CloudWatch duration alarms"
  value       = [for k, v in aws_cloudwatch_metric_alarm.lambda_duration : v.alarm_name]
}

output "billing_alarm_name" {
  description = "Name of billing alarm"
  value       = aws_cloudwatch_metric_alarm.billing.alarm_name
}