import json
import boto3
import os
import base64

dynamodb = boto3.resource("dynamodb")
table = dynamodb.Table(os.environ['TABLE_NAME'])

def handler(event, context):
    # HTTP API v2 method location
    method = event.get("requestContext", {}).get("http", {}).get("method")

    # -------- GET --------
    if method == "GET":
        response = table.scan()
        return {
            "statusCode": 200,
            "headers": {"Content-Type": "application/json"},
            "body": json.dumps(response.get("Items", []))
        }

    # -------- POST --------
    if method == "POST":
        try:
            body = event.get("body")

            if body is None:
                raise ValueError("Missing request body")

            if event.get("isBase64Encoded"):
                body = base64.b64decode(body).decode()

            data = json.loads(body)

            if "order_id" not in data:
                raise ValueError("order_id is required")

            table.put_item(Item=data)

            return {
                "statusCode": 201,
                "headers": {"Content-Type": "application/json"},
                "body": json.dumps({"message": "Item created"})
            }

        except Exception as e:
            return {
                "statusCode": 400,
                "headers": {"Content-Type": "application/json"},
                "body": json.dumps({"error": str(e)})
            }

    return {
        "statusCode": 405,
        "body": json.dumps({"error": f"Method {method} not allowed"})
    }
