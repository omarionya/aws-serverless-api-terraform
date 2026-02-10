resource "aws_lambda_function" "this" {
  function_name = var.function_name
  handler       = var.handler        # e.g., index.handler
  runtime       = var.runtime        # e.g., python3.11
  role          = var.lambda_role_arn
  filename      = var.source_path    # path to deployment zip

  environment {
    variables = {
      TABLE_NAME = var.dynamodb_table_name
    }
  }

  # Optional: timeout and memory
  timeout      = var.timeout
  memory_size  = var.memory_size

  tags = var.tags
}

resource "aws_lambda_permission" "allow_apigw" {
  statement_id  = "AllowAPIGatewayInvoke"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.this.function_name
  principal     = "apigateway.amazonaws.com"
  source_arn    = "${var.api_execution_arn}/*/*"
}

