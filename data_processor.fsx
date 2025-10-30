open System
open System.IO

// Function that processes data using pipeline
let processAndSaveData data =
    data
    |> List.map (fun x -> x * 2)                    // Double each element
    |> List.filter (fun x -> x > 10)               // Keep only elements greater than 10
    |> List.sort                                     // Sort the results
    |> List.rev                                      // Reverse the order
    |> fun processedData -> 
        let randomFileName = Path.GetRandomFileName() + ".txt"
        let content = processedData |> List.map string |> String.concat "\n"
        File.WriteAllText(randomFileName, content)
        printfn "Data processed and saved to: %s" randomFileName
        processedData

// Example usage
let sampleData = [1; 5; 3; 8; 12; 7; 15; 20; 9; 11]
let result = processAndSaveData sampleData
printfn "Original data: %A" sampleData
printfn "Processed data: %A" result

// Find and display the created file
let txtFiles = 
    Directory.GetFiles(Environment.CurrentDirectory, "*.txt")
    |> Array.sortBy (fun f -> (File.GetLastWriteTime(f)))
    
match txtFiles with
| [||] -> printfn "No .txt files found in current directory"
| files -> 
    files 
    |> Array.iter (fun f -> printfn "Created file: %s" f)