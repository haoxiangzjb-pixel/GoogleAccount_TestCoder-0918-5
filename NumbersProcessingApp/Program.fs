// For more information see https://aka.ms/fsharp-console-apps
open System
open System.IO

// Function to process a list of numbers (example: square each number and filter even numbers)
let processNumbers numbers =
    numbers
    |> List.map (fun x -> x * x)  // Square each number
    |> List.filter (fun x -> x % 2 = 0)  // Keep only even squares

// Generate a random filename
let generateRandomFileName extension =
    let random = Random()
    let chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
    let nameLength = 10
    let randomName = 
        [1..nameLength] 
        |> List.map (fun _ -> chars.[random.Next(chars.Length)])
        |> List.toArray
        |> System.String
    sprintf "%s%s" randomName extension

// Main program
[<EntryPoint>]
let main argv =
    let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]
    
    // Process the numbers
    let processedNumbers = processNumbers numbers
    
    // Generate a random filename
    let fileName = generateRandomFileName ".txt"
    
    // Convert the processed numbers to a string
    let content = sprintf "Original numbers: %A\nProcessed numbers (squared and filtered for even): %A" numbers processedNumbers
    
    // Write the content to the file
    File.WriteAllText(fileName, content)
    
    printfn "Original numbers: %A" numbers
    printfn "Processed numbers (squared and filtered for even): %A" processedNumbers
    printfn "Results saved to file: %s" fileName
    
    0 // return an integer exit code
