// F# program to process a list of numbers
open System

// Function to calculate the sum of a list of numbers
let sumList lst = List.sum lst

// Function to calculate the average of a list of numbers
let averageList lst = 
    if List.isEmpty lst then 0.0
    else (float (List.sum lst)) / (float (List.length lst))

// Function to find the maximum value in a list
let maxList lst = 
    if List.isEmpty lst then None
    else Some (List.max lst)

// Function to find the minimum value in a list
let minList lst = 
    if List.isEmpty lst then None
    else Some (List.min lst)

// Function to filter even numbers
let evenNumbers lst = List.filter (fun x -> x % 2 = 0) lst

// Function to filter odd numbers
let oddNumbers lst = List.filter (fun x -> x % 2 <> 0) lst

// Function to square each number in the list
let squareNumbers lst = List.map (fun x -> x * x) lst

// Function to double each number in the list
let doubleNumbers lst = List.map (fun x -> x * 2) lst

// Function to get only positive numbers
let positiveNumbers lst = List.filter (fun x -> x > 0) lst

// Main processing function
let processNumbers numbers =
    printfn "Original list: %A" numbers
    printfn "Sum: %d" (sumList numbers)
    printfn "Average: %.2f" (averageList numbers)
    printfn "Maximum: %A" (maxList numbers)
    printfn "Minimum: %A" (minList numbers)
    printfn "Even numbers: %A" (evenNumbers numbers)
    printfn "Odd numbers: %A" (oddNumbers numbers)
    printfn "Squared numbers: %A" (squareNumbers numbers)
    printfn "Doubled numbers: %A" (doubleNumbers numbers)
    printfn "Positive numbers: %A" (positiveNumbers numbers)
    printfn ""

// Example lists to process
let numbers1 = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]
let numbers2 = [15; 23; 8; 42; 7; 19; 33]
let numbers3 = [-5; -2; 0; 3; 7; -1; 12; 18]

printfn "Processing first list:"
processNumbers numbers1

printfn "Processing second list:"
processNumbers numbers2

printfn "Processing third list (with negative numbers):"
processNumbers numbers3

// Additional processing: combining operations
let processedNumbers = 
    numbers1
    |> List.filter (fun x -> x > 5)  // Keep numbers greater than 5
    |> List.map (fun x -> x * x)     // Square them
    |> List.sort
printfn "Numbers > 5, squared and sorted: %A" processedNumbers