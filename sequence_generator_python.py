import random
import string

def generate_sequence_with_list_comprehension():
    """Generate a sequence using list comprehension similar to Erlang's approach"""
    # Generate a sequence like [X * 2 || X <- lists:seq(1, 10)] in Erlang
    sequence = [x * 2 for x in range(1, 11)]
    
    # Generate a random filename
    random_suffix = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    filename = f"sequence_output_{random_suffix}.txt"
    
    # Write the sequence to the file
    with open(filename, 'w') as f:
        f.write(f"Generated sequence: {sequence}\n")
        f.write(f"This represents the Erlang list comprehension: [X * 2 || X <- lists:seq(1, 10)]\n")
    
    print(f"Sequence {sequence} saved to file: {filename}")
    return filename

# Run the function
if __name__ == "__main__":
    generate_sequence_with_list_comprehension()