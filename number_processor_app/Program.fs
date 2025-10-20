// F# program to process a list of numbers

// Function to calculate the sum of a list
let sumList lst = List.sum lst

// Function to calculate the average of a list
let avgList lst = 
    if List.isEmpty lst then 0.0
    else (float (sumList lst)) / (float (List.length lst))

// Function to filter even numbers
let filterEven lst = List.filter (fun x -> x % 2 = 0) lst

// Function to square each number in the list
let squareList lst = List.map (fun x -> x * x) lst

// Main processing function
let processNumbers numbers =
    printfn "Original list: %A" numbers
    printfn "Sum: %d" (sumList numbers)
    printfn "Average: %.2f" (avgList numbers)
    printfn "Even numbers: %A" (filterEven numbers)
    printfn "Squared numbers: %A" (squareList numbers)

// Example usage with a sample list
let sampleNumbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]
processNumbers sampleNumbers

// Additional example with different numbers
printfn "\n--- Another example ---"
let anotherList = [15; 22; 7; 31; 14; 9; 44]
processNumbers anotherList