variable "api_name" {
  description = "API Gateway name"
  type        = string
}

variable "lambda_invoke_arn" {
  description = "Lambda function invoke ARN"
  type        = string
}

variable "stage_name" {
  description = "Deployment stage name"
  type        = string
  default     = "dev"
}

variable "routes" {
  description = "Map of API routes to create"
  type = map(object({
    method = string
    path   = string
  }))
}

variable "tags" {
  description = "Tags to apply to API Gateway"
  type        = map(string)
  default     = {}
}
