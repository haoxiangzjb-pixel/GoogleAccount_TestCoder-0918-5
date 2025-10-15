open System
open System.IO

// Function to generate a random filename
let generateRandomFileName extension =
    let chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
    let random = Random()
    let fileName = 
        [1..10] 
        |> List.map (fun _ -> chars.[random.Next(chars.Length)])
        |> List.toArray
        |> String
    sprintf "%s%s" fileName extension

// Function to process a list of numbers
let processNumbers numbers =
    numbers
    |> List.map (fun x -> x * x)  // Square each number as an example processing
    |> List.filter (fun x -> x > 10)  // Keep only numbers greater than 10
    |> List.sort  // Sort the results

// Main execution
let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]
let processedNumbers = processNumbers numbers

let fileName = generateRandomFileName ".txt"
let filePath = Path.Combine(Directory.GetCurrentDirectory(), fileName)

// Write the processed numbers to the file
let content = 
    sprintf "Original numbers: %A\nProcessed numbers: %A" numbers processedNumbers
File.WriteAllText(filePath, content)

printfn "Processed numbers saved to file: %s" filePath
printfn "Original numbers: %A" numbers
printfn "Processed numbers: %A" processedNumbers