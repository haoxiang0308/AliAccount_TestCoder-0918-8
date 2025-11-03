from fastapi import FastAPI

app = FastAPI()

@app.post("/data/")
async def handle_post_request(request_data: dict):
    return {"message": "Data received successfully", "received_data": request_data}

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)
