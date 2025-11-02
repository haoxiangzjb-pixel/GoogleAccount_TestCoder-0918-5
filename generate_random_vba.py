import random
import string
import os

def generate_random_filename():
    """Generate a random filename with .vba extension"""
    letters = string.ascii_lowercase
    random_name = ''.join(random.choice(letters) for _ in range(10))
    return f"{random_name}.vba"

def main():
    # Read the original VBA macro
    with open('/workspace/format_macro.vba', 'r') as f:
        vba_content = f.read()
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Write the VBA macro to the randomly named file
    with open(f'/workspace/{random_filename}', 'w') as f:
        f.write(vba_content)
    
    print(f"VBA macro saved to: /workspace/{random_filename}")

if __name__ == "__main__":
    main()