// F#记录类型定义用于表示图书信息
type Book = {
    Id: int
    Title: string
    Author: string
    ISBN: string
    PublicationYear: int
    Genre: string
    Price: decimal
    InStock: bool
}

// 示例：创建一个图书实例
let sampleBook = {
    Id = 1
    Title = "F# Programming Guide"
    Author = "John Doe"
    ISBN = "978-1234567890"
    PublicationYear = 2023
    Genre = "Programming"
    Price = 29.99m
    InStock = true
}

// 打印图书信息的辅助函数
let printBook (book: Book) =
    printfn "ID: %d" book.Id
    printfn "Title: %s" book.Title
    printfn "Author: %s" book.Author
    printfn "ISBN: %s" book.ISBN
    printfn "Publication Year: %d" book.PublicationYear
    printfn "Genre: %s" book.Genre
    printfn "Price: $%.2f" book.Price
    printfn "In Stock: %b" book.InStock

// 示例用法
printBook sampleBook