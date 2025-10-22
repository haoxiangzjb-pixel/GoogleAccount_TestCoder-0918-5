// Test script for the filterEvenNumbers function

// Import the function
const { filterEvenNumbersAndSave } = require('./filterEvenNumbers');

// Example usage with a sample array
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20];

console.log("Original array:", numbers);

// Call the function to filter even numbers and save them
const savedFilePath = filterEvenNumbersAndSave(numbers);

console.log("Function completed. Check the file:", savedFilePath);