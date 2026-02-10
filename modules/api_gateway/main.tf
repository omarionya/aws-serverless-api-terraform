# API GATEWAY
resource "aws_apigatewayv2_api" "this" {
    name=var.api_name
    protocol_type = "HTTP"
    tags=var.tags

}

# API LAMBDA INTEGRATION

resource "aws_apigatewayv2_integration" "lambda" {
  api_id=aws_apigatewayv2_api.this.id
  integration_type = "AWS_PROXY"
  integration_uri = var.lambda_invoke_arn
  payload_format_version = "2.0"
}

# CREATE API ROUTES
resource "aws_apigatewayv2_route" "routes" {
    for_each = var.routes
    api_id=aws_apigatewayv2_api.this.id
    route_key = "${each.value.method} ${each.value.path}"
    target = "integrations/${aws_apigatewayv2_integration.lambda.id}"
}
# DEPLOY

resource "aws_apigatewayv2_stage" "default" {
    api_id=aws_apigatewayv2_api.this.id
    name=var.stage_name
    auto_deploy = true

}