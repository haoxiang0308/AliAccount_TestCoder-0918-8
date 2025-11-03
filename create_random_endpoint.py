from fastapi import FastAPI
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def create_fastapi_endpoint_file():
    """Create a FastAPI endpoint and save it to a randomly named .py file"""
    # Example endpoint code to save
    endpoint_code = '''from fastapi import FastAPI

app = FastAPI()

@app.post("/data/")
async def handle_post_request(request_data: dict):
    return {"message": "Data received successfully", "received_data": request_data}

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)
'''
    
    random_filename = generate_random_filename()
    
    # Write the code to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(endpoint_code)
    
    print(f"FastAPI endpoint saved to: {random_filename}")
    return random_filename

if __name__ == "__main__":
    create_fastapi_endpoint_file()