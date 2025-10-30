# Random File Writer - Haskell Program

This directory contains a Haskell program that reads user input and saves it to a file with a random name.

## Program Description

The program `random_file_writer.hs` does the following:
1. Prompts the user to enter text
2. Generates a random filename with timestamp (format: `user_input_YYYYMMDD_HHMMSS_randomstring.txt`)
3. Saves the user input to the randomly named file
4. Reports the name of the created file

## Dependencies

- Haskell GHC compiler
- Standard Haskell libraries (System.Random, Data.Time, etc.)

## How to Run

```bash
# Compile the program
ghc random_file_writer.hs

# Run the compiled program
./random_file_writer
```

Then enter your text and press Ctrl+D (or Ctrl+Z on Windows) to finish input.

## Example Usage

```
Enter your text (press Ctrl+D or Ctrl+Z on a new line to finish):
This is my sample text
On multiple lines
Text saved to file: user_input_20231031_123045_abcd1234.txt
```

This will create a file named something like `user_input_20231031_123045_abcd1234.txt` containing the entered text.