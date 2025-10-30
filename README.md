# Filter Even Numbers Function

This project contains a JavaScript function that filters even numbers from an array and saves them to a randomly named file.

## Function: `filterAndSaveEvenNumbers(numbers, outputDir)`

- `numbers`: An array of numbers to filter
- `outputDir`: Optional directory to save the file (defaults to './')

The function filters out even numbers from the input array and saves them to a JSON file with a random name in the format: `even_numbers_{timestamp}_{randomNumber}.json`

## Example Usage:

```javascript
const { filterAndSaveEvenNumbers } = require('./filterEvenNumbers');

const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
filterAndSaveEvenNumbers(numbers); // Saves even numbers [2, 4, 6, 8, 10] to a random JSON file
```

## Files:

- `filterEvenNumbers.js`: Contains the main function
- `testFilterEven.js`: A test file demonstrating the function usage