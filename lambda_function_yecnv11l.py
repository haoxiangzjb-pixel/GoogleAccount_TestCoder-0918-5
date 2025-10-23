def lambda_handler(event, context):
    """
    AWS Lambda function that returns a success message.
    
    Parameters:
    event (dict): The event object containing information about the triggering event
    context (object): The context object containing runtime information
    
    Returns:
    dict: A dictionary containing the HTTP response
    """
    # Create a success response
    response = {
        'statusCode': 200,
        'headers': {
            'Content-Type': 'application/json'
        },
        'body': {
            'message': 'Success! The Lambda function executed successfully.',
            'status': 'OK'
        }
    }
    
    return response

# Example usage (this would normally be triggered by AWS services)
if __name__ == "__main__":
    # Simulate a test call
    test_event = {}
    test_context = type('Context', (), {'aws_request_id': 'test-id'})()
    result = lambda_handler(test_event, test_context)
    print(result)