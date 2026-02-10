# AWS Provider
provider "aws" {
  region  = "us-east-1"
  profile = "aws-lab"
}

module "dynamodb" {
  source     = "../../modules/dynamodb"
  table_name = "order-table-dev"
  hash_key   = "order_id"

  tags = {
    Environment = "dev"
    Project     = "serverless-api"
  }

}

# IAM role for lambda

module "iam" {
  source             = "../../modules/iam"
  role_name          = "lambda-exec-role-dev"
  dynamodb_table_arn = module.dynamodb.table_arn

}

#lambda funtion

module "lambda" {
  source              = "../../modules/lambda"
  function_name       = "orders-handler-dev"
  handler             = "index.handler"
  runtime             = "python3.11"
  source_path         = "../../modules/lambda/orders.zip"
  lambda_role_arn     = module.iam.lambda_role_arn
  dynamodb_table_name = module.dynamodb.table_name



  api_execution_arn   = module.api_gateway.execution_arn

  tags = {
    Environment = "dev"
    Project     = "serverless-api"
  }

}

# API gateway

module "api_gateway" {
  source            = "../../modules/api_gateway"
  api_name          = "serverless-api-dev"
  lambda_invoke_arn = module.lambda.lambda_invoke_arn
  stage_name        = "dev"

  routes = {
    get_orders  = { method = "GET", path = "/orders" }
    post_orders = { method = "POST", path = "/orders" }
  }

  tags = {
    Environment = "dev"
    Project     = "serverless-api"
  }

}