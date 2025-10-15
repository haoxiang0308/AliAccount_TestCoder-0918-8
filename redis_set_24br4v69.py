import redis

def set_redis_key():
    try:
        # Connect to Redis (assuming default localhost:6379)
        r = redis.Redis(host='localhost', port=6379, db=0, decode_responses=True)
        
        # Set a key-value pair
        key = "example_key"
        value = "example_value"
        r.set(key, value)
        
        print(f"Successfully set key '{key}' with value '{value}' in Redis")
        
        # Verify the value was set
        retrieved_value = r.get(key)
        print(f"Retrieved value for '{key}': {retrieved_value}")
        
    except Exception as e:
        print(f"Error connecting to Redis or setting key: {e}")

if __name__ == "__main__":
    set_redis_key()