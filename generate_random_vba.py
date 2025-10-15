import os
import random
import string
import shutil

def generate_random_vba_filename():
    """Generate a random .vba filename"""
    # Generate a random string of 10 characters
    random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_string}.vba"

def copy_macro_to_random_file():
    """Copy the format macro to a randomly named .vba file"""
    source_file = "format_macro.vba"
    random_filename = generate_random_vba_filename()
    
    # Copy the source file to the new random filename
    shutil.copy2(source_file, random_filename)
    
    print(f"VBA macro copied to: {random_filename}")
    return random_filename

if __name__ == "__main__":
    if os.path.exists("format_macro.vba"):
        random_file = copy_macro_to_random_file()
        print(f"Successfully created {random_file} with the Excel formatting macro.")
    else:
        print("Error: format_macro.vba file not found!")