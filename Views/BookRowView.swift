//
//  BookRowView.swift
//  BookTracker
//
//  Created by Rei Soemanto on 05/03/26.
//

import SwiftUI

struct BookRowView: View {
    let book: Book
    
    var body: some View {
        HStack(spacing: 15) {
            Image(systemName: book.coverIcon)
                .font(.title)
                .frame(width: 60, height: 80)
                .background(Color(.systemGray6))
                .cornerRadius(8)
            
            VStack(alignment: .leading, spacing: 5) {
                Text(book.title)
                    .font(.headline)
                Text(book.author)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
            
            Spacer()
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(Color.white)
        .cornerRadius(15)
        .shadow(color: Color.gray.opacity(0.4), radius: 5, x: 0, y: 2)
    }
}

#Preview {
    BookRowView(book: Book(
        title: "The Swift Programming Language",
        author: "Apple",
        coverIcon: "swift",
        pageCount: 1000,
        synopsis: "The official guide to Swift. A must-read for iOS developers."
    ))
}
