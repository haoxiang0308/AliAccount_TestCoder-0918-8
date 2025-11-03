from fastapi import FastAPI
import random
import string

app = FastAPI()

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

@app.post("/save-endpoint/")
async def save_endpoint(data: dict):
    """
    A POST endpoint that saves its code to a randomly named .py file
    """
    # The endpoint implementation would go here
    # For now, we'll just return a success message
    random_filename = generate_random_filename()
    
    # Example endpoint code to save
    endpoint_code = '''
from fastapi import FastAPI

app = FastAPI()

@app.post("/data/")
async def handle_post_request(request_data: dict):
    return {"message": "Data received successfully", "received_data": request_data}
'''
    
    # Write the code to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(endpoint_code)
    
    return {
        "message": "Endpoint code saved successfully",
        "filename": random_filename,
        "received_data": data
    }

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)