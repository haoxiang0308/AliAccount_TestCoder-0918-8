// F# program to process a list of numbers

// Function to filter even numbers
let filterEvens numbers = 
    numbers |> List.filter (fun x -> x % 2 = 0)

// Function to square each number
let squareNumbers numbers = 
    numbers |> List.map (fun x -> x * x)

// Function to calculate sum of numbers
let sumNumbers numbers = 
    numbers |> List.sum

// Function to find maximum value
let maxNumber numbers = 
    match numbers with
    | [] -> None
    | _ -> Some (List.max numbers)

// Function to calculate average
let average numbers = 
    match numbers with
    | [] -> None
    | _ -> Some (List.average numbers)

// Main processing function
let processNumbers numbers = 
    printfn "Original list: %A" numbers
    printfn "Filtered evens: %A" (filterEvens numbers)
    printfn "Squared numbers: %A" (squareNumbers numbers)
    printfn "Sum: %d" (sumNumbers numbers)
    printfn "Max: %A" (maxNumber numbers)
    match average numbers with
    | Some avg -> printfn "Average: %.2f" avg
    | None -> printfn "Average: N/A (empty list)"

// Example list of numbers to process
let sampleNumbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]

// Process the numbers
processNumbers sampleNumbers

// Additional example with different numbers
printfn "\n--- Processing another list ---"
let anotherList = [15; 23; 8; 42; 7; 19; 33]
processNumbers anotherList