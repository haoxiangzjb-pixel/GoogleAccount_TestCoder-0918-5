# Filter Even Numbers Function

This project contains a JavaScript function that filters even numbers from an array and saves them to a randomly named file.

## Functionality

- Filters even numbers from an input array
- Saves the filtered numbers to a randomly named JSON file
- Returns the path of the created file

## Usage

```javascript
const { filterEvenNumbersAndSave } = require('./filterEvenNumbers.js');

// Example usage:
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12];
const filePath = filterEvenNumbersAndSave(numbers);
```

## Example

When running the example in the file:
- Input: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12]
- Output: [2, 4, 6, 8, 10, 12] saved to a randomly named JSON file