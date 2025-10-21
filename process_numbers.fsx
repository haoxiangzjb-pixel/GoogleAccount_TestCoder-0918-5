open System
open System.IO

// Function to process a list of numbers
let processNumbers numbers =
    numbers
    |> List.map (fun x -> x * x)  // Square each number
    |> List.filter (fun x -> x > 10)  // Keep only numbers greater than 10
    |> List.sort  // Sort in ascending order

// Generate a random filename
let generateRandomFileName () =
    let chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
    let random = Random()
    let fileName = 
        [1..10] 
        |> List.map (fun _ -> chars.[random.Next(chars.Length)])
        |> List.toArray
        |> String
    sprintf "/workspace/output_%s.txt" fileName

// Main execution
let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]
let processedNumbers = processNumbers numbers

let fileName = generateRandomFileName()
File.WriteAllText(fileName, (String.concat ", " (List.map string processedNumbers)))

printfn "Original numbers: %A" numbers
printfn "Processed numbers: %A" processedNumbers
printfn "Results saved to: %s" fileName