from fastapi import FastAPI
import uvicorn
import random
import string

app = FastAPI()

@app.post("/data")
async def receive_post_data(item: dict):
    """
    A POST endpoint that accepts JSON data
    """
    # Process the received data
    item_id = ''.join(random.choices(string.ascii_letters + string.digits, k=8))
    item['id'] = item_id
    return {
        "message": "Data received successfully",
        "received_data": item,
        "item_id": item_id
    }

if __name__ == "__main__":
    uvicorn.run(app, host="0.0.0.0", port=8000)