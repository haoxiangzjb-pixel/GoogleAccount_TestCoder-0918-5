import random
import string
import os
from datetime import datetime

def generate_random_vba_file():
    # Read the original macro content
    with open('format_excel_macro.bas', 'r') as f:
        macro_content = f.read()
    
    # Generate a random filename with .vba extension
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    random_filename = f"{random_name}.vba"
    
    # Write the macro content to the new random-named file
    with open(random_filename, 'w') as f:
        f.write(macro_content)
    
    print(f"Created randomly named VBA file: {random_filename}")
    return random_filename

if __name__ == "__main__":
    generate_random_vba_file()