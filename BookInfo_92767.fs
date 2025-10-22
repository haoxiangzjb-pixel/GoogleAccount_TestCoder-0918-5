// F# record type to represent book information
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

// Example of creating a book instance
let exampleBook = {
    Id = 101
    Title = "F# for Beginners"
    Author = "F# Software Foundation"
    ISBN = "978-0987654321"
    PublicationYear = 2022
    Genre = "Tutorial"
    Price = 39.99m
    InStock = true
}

printfn "Created book: %A" exampleBook
