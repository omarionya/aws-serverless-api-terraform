# IAM role for lambda

resource "aws_iam_role" "lambda_exec" {
  name=var.role_name
  assume_role_policy = data.aws_iam_policy_document.lambda_assume_role.json

}
# Trust policy for Lambda
data "aws_iam_policy_document" "lambda_assume_role" {
  statement {
    actions = ["sts:AssumeRole"]

    principals {
      type        = "Service"
      identifiers = ["lambda.amazonaws.com"]
    }
  }
}

# Inline policy for Lambda to access DynamoDB + CloudWatch Logs
resource "aws_iam_policy" "lambda_policy" {
  name        = "${var.role_name}-policy"
  description = "Policy for Lambda to access DynamoDB and logs"
  policy      = data.aws_iam_policy_document.lambda_policy.json
}

# Attach policy to role
resource "aws_iam_role_policy_attachment" "lambda_attach" {
  role       = aws_iam_role.lambda_exec.name
  policy_arn = aws_iam_policy.lambda_policy.arn
}

# DynamoDB & CloudWatch policy
data "aws_iam_policy_document" "lambda_policy" {
  statement {
    actions = [
      "dynamodb:PutItem",
      "dynamodb:GetItem",
      "dynamodb:UpdateItem",
      "dynamodb:DeleteItem",
      "dynamodb:Scan",
      "dynamodb:Query"
    ]
    resources = [var.dynamodb_table_arn]
  }

  statement {
    actions = [
      "logs:CreateLogGroup",
      "logs:CreateLogStream",
      "logs:PutLogEvents"
    ]
    resources = ["arn:aws:logs:*:*:*"]
  }
}

