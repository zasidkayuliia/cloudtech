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