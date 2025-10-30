output "table_id" {
  description = "ID of the table"
  value       = aws_dynamodb_table.this.id
}

output "table_arn" {
  description = "ARN of the table"
  value       = aws_dynamodb_table.this.arn
}

output "stream_arn" {
  description = "ARN of the stream"
  value       = aws_dynamodb_table.this.stream_arn
}
