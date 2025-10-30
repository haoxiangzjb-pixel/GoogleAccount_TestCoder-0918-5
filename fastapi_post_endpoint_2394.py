from fastapi import FastAPI
import uvicorn
from pydantic import BaseModel
from typing import Optional
import random
import string

app = FastAPI()

# Define a request model
class PostRequest(BaseModel):
    name: str
    email: str
    message: Optional[str] = None

# Define a response model
class PostResponse(BaseModel):
    id: str
    message: str
    received_data: PostRequest

@app.post("/data", response_model=PostResponse)
async def handle_post_request(request: PostRequest):
    """
    A POST endpoint that receives data and returns a confirmation
    """
    # Generate a random ID for the request
    random_id = ''.join(random.choices(string.ascii_letters + string.digits, k=8))
    
    # Process the request (in this example, we just return the data back)
    response = PostResponse(
        id=random_id,
        message="Data received successfully",
        received_data=request
    )
    
    return response

# Run the application if this file is executed directly
if __name__ == "__main__":
    uvicorn.run(app, host="0.0.0.0", port=8000)