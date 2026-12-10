import json

def lambda_handler(event, context):
    print("Northstar training function invoked")
    return {
        "statusCode": 200,
        "body": json.dumps({"message": "Hello from Northstar Financial Services"})
    }
