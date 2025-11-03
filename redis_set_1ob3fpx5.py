#!/usr/bin/env python3
"""
Python script to set a key-value in Redis
"""

import redis
import sys

def set_redis_key_value():
    """
    Connects to Redis and sets a key-value pair
    """
    try:
        # Connect to Redis (default host and port)
        r = redis.Redis(host='localhost', port=6379, db=0, decode_responses=True)
        
        # Test the connection
        r.ping()
        print("Connected to Redis successfully!")
        
        # Set a key-value pair
        key = "test_key"
        value = "test_value"
        r.set(key, value)
        print(f"Set key '{key}' with value '{value}'")
        
        # Retrieve and print the value to confirm
        retrieved_value = r.get(key)
        print(f"Retrieved value for '{key}': {retrieved_value}")
        
        return True
        
    except redis.ConnectionError:
        print("Could not connect to Redis. Please make sure Redis server is running.")
        return False
    except Exception as e:
        print(f"An error occurred: {e}")
        return False

if __name__ == "__main__":
    success = set_redis_key_value()
    if not success:
        sys.exit(1)