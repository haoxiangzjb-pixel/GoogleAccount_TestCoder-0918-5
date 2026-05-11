#!/usr/bin/env python3
import redis

# Connect to Redis server (adjust host/port/password as needed)
r = redis.Redis(host='localhost', port=6379, db=0)

# Set a key-value pair
key = "my_key"
value = "my_value"
r.set(key, value)

print(f"Set '{key}' = '{value}' in Redis")

# Retrieve and verify the value
retrieved_value = r.get(key)
if retrieved_value:
    print(f"Retrieved '{key}' = '{retrieved_value.decode()}' from Redis")
else:
    print(f"Key '{key}' not found")
