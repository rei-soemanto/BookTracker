//
//  BookViewModel.swift
//  BookTracker
//
//  Created by Rei Soemanto on 05/03/26.
//

import Foundation
internal import Combine

class BookViewModel: ObservableObject {
    @Published var allBooks: [Book] = [
        Book(title: "The Swift Programming Language", author: "Apple", coverIcon: "swift", pageCount: 1000, synopsis: "The official guide to Swift. A must-read for iOS developers."),
        Book(title: "1984", author: "George Orwell", coverIcon: "eye", pageCount: 328, synopsis: "A dystopian social science fiction novel and cautionary tale."),
        Book(title: "To Kill a Mockingbird", author: "Harper Lee", coverIcon: "bird", pageCount: 281, synopsis: "A novel about the serious issues of rape and racial inequality."),
        Book(title: "The Great Gatsby", author: "F. Scott Fitzgerald", coverIcon: "sparkles", pageCount: 208, synopsis: "A story of the fabulously wealthy Jay Gatsby and his love for the beautiful Daisy Buchanan.")
    ]
    
    var savedBooks: [Book] {
        allBooks.filter { $0.isSaved }
    }
    
    func toggleSave(for book: Book) {
        if let index = allBooks.firstIndex(where: { $0.id == book.id }) {
            allBooks[index].isSaved.toggle()
        }
    }
    
    func deleteSavedBook(at offsets: IndexSet) {
        let booksToDelete = offsets.map { savedBooks[$0] }
        for book in booksToDelete {
            toggleSave(for: book)
        }
    }
}
