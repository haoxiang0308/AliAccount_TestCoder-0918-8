import json


def lambda_handler(event, context):
    """
    AWS Lambda function that returns a success message.
    
    Parameters:
    event: The event object passed to the Lambda function
    context: The context object passed to the Lambda function
    
    Returns:
    dict: A dictionary containing the HTTP response
    """
    # Create a success response
    response = {
        "statusCode": 200,
        "headers": {
            "Content-Type": "application/json"
        },
        "body": json.dumps({
            "message": "Success! The Lambda function executed successfully.",
            "status": "ok"
        })
    }
    
    return response


# Example invocation (this would typically be handled by AWS Lambda infrastructure)
if __name__ == "__main__":
    # Simulate an event and context for local testing
    test_event = {}
    test_context = type('obj', (object,), {'aws_request_id': 'test-id'})()
    
    result = lambda_handler(test_event, test_context)
    print(json.dumps(result, indent=2))