output "dynamodb_table_name" {
  value = module.dynamodb.table_name
}

output "lambda_function_arn" {
  value = module.lambda.lambda_function_arn
}

output "api_endpoint" {
  value = module.api_gateway.api_endpoint
}
