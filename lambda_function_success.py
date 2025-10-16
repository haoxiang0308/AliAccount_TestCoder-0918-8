def lambda_handler(event, context):
    """
    AWS Lambda function that returns a success message.
    
    Parameters:
    event (dict): The event data passed to the Lambda function
    context (object): Runtime information of the Lambda function
    
    Returns:
    dict: A response object with a success message
    """
    # Create a success response
    response = {
        'statusCode': 200,
        'body': {
            'message': 'Success! The Lambda function executed successfully.',
            'status': 'OK'
        },
        'headers': {
            'Content-Type': 'application/json'
        }
    }
    
    return response


# Alternative implementation with string body
def lambda_handler_alt(event, context):
    """
    Alternative AWS Lambda function that returns a success message with string body.
    """
    import json
    
    # Create response body
    body = {
        'message': 'Lambda function executed successfully!',
        'status': 'success',
        'event_received': event is not None
    }
    
    response = {
        'statusCode': 200,
        'body': json.dumps(body),
        'headers': {
            'Content-Type': 'application/json'
        }
    }
    
    return response