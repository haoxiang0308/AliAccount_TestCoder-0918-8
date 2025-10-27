open System
open System.IO

// Function to process a list of numbers (example: square each number)
let processNumbers numbers = 
    numbers |> List.map (fun x -> x * x)

// Function to generate a random filename
let generateRandomFileName extension =
    let random = Random()
    let chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
    let randomString = 
        [|1..10|] 
        |> Array.map (fun _ -> chars.[random.Next(chars.Length)])
        |> System.String
    sprintf "%s%s" randomString extension

// Main program
let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]

let processedNumbers = processNumbers numbers

let fileName = generateRandomFileName ".txt"

// Save the processed numbers to the file
let content = 
    sprintf "Original numbers: %A\nProcessed numbers: %A" numbers processedNumbers

File.WriteAllText(fileName, content)

printfn "Original numbers: %A" numbers
printfn "Processed numbers: %A" processedNumbers
printfn "Data saved to file: %s" fileName