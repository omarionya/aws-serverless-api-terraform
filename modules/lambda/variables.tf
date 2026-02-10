variable "function_name" {
  description = "Name of the Lambda function"
  type        = string
}

variable "handler" {
  description = "Lambda function entrypoint"
  type        = string
}

variable "runtime" {
  description = "Lambda runtime environment"
  type        = string
}

variable "source_path" {
  description = "Path to the Lambda deployment package (.zip)"
  type        = string
}

variable "lambda_role_arn" {
  description = "IAM Role ARN for Lambda execution"
  type        = string
}

variable "dynamodb_table_name" {
  description = "DynamoDB table name Lambda will access"
  type        = string
}

variable "timeout" {
  description = "Lambda timeout in seconds"
  type        = number
  default     = 10
}

variable "memory_size" {
  description = "Lambda memory in MB"
  type        = number
  default     = 128
}

variable "tags" {
  description = "Tags to apply to Lambda"
  type        = map(string)
  default     = {}
}
variable "api_execution_arn"{
  type=string
}