def lambda_handler(event, context):
    """
    AWS Lambda function that returns a success message.
    
    Parameters:
    event (dict): The event dict that contains the request parameters
    context (object): The context object that provides information about the Lambda invocation
    
    Returns:
    dict: A dictionary containing the response
    """
    # Create the response
    response = {
        'statusCode': 200,
        'body': {
            'message': 'Success! The Lambda function executed successfully.',
            'status': 'ok'
        },
        'headers': {
            'Content-Type': 'application/json'
        }
    }
    
    return response


# Example usage when running locally (not in AWS Lambda)
if __name__ == "__main__":
    # Simulate a Lambda event and context
    test_event = {}
    test_context = type('Context', (object,), {
        'function_name': 'test_lambda',
        'function_version': '$LATEST',
        'invoked_function_arn': 'arn:aws:lambda:us-east-1:123456789012:function:test_lambda',
        'memory_limit_in_mb': '128',
        'aws_request_id': 'c6af9ac6-7b61-11e6-9a4c-9801bba7a08c',
        'log_group_name': '/aws/lambda/test_lambda',
        'log_stream_name': '2023/10/24/[$LATEST]f2d4b1ba7a3a4a1d8a1b2c3d4e5f6a7b',
    })()
    
    result = lambda_handler(test_event, test_context)
    print(result)