open System
open System.IO

// Function to process data using pipeline
let processData data =
    data
    |> List.map (fun x -> x * 2)                    // Double each element
    |> List.filter (fun x -> x > 10)               // Keep only values > 10
    |> List.sort                                     // Sort the values
    |> List.rev                                      // Reverse the order

// Function to save processed data to a file with random name
let saveToFile data =
    let random = Random()
    let fileName = sprintf "processed_data_%d.txt" (random.Next(10000, 99999))
    let content = data |> List.map string |> String.concat "\n"
    File.WriteAllText(fileName, content)
    printfn "Data saved to file: %s" fileName
    fileName

// Example usage
let originalData = [1; 5; 3; 8; 12; 7; 15; 20; 9; 11]

let processedData = originalData |> processData

printfn "Original data: %A" originalData
printfn "Processed data: %A" processedData

let fileName = processedData |> saveToFile

printfn "Processing complete. File created: %s" fileName