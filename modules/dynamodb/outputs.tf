output "courses_table_name" {
  value = aws_dynamodb_table.courses.name
}

output "courses_table_arn" {
  value = aws_dynamodb_table.courses.arn
}

output "authors_table_name" {
  value = aws_dynamodb_table.authors.name
}

output "authors_table_arn" {
  value = aws_dynamodb_table.authors.arn
}