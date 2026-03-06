//
//  BookDetailView.swift
//  BookTracker
//
//  Created by Rei Soemanto on 05/03/26.
//

import SwiftUI

struct BookDetailView: View {
    @EnvironmentObject var viewModel: BookViewModel
    var book: Book

    var isSaved: Bool {
        viewModel.allBooks.first(where: { $0.id == book.id })?.isSaved ?? false
    }
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                Image(systemName: book.coverIcon)
                    .font(.system(size: 80))
                    .frame(width: 200, height: 280)
                    .background(Color(.systemGray6))
                    .cornerRadius(15)
                    .padding(.top, 20)
                
                VStack(spacing: 5) {
                    Text(book.title)
                        .font(.title)
                        .fontWeight(.bold)
                        .multilineTextAlignment(.center)
                    Text(book.author)
                        .font(.title3)
                        .foregroundColor(.secondary)
                    HStack {
                        Image (systemName: "book.pages")
                        Text("\(book.pageCount) Pages")
                    }
                        .font(.subheadline)
                        .foregroundColor(Color(.systemGray3))
                }
                
                Spacer()
                
                Button(action: {
                    viewModel.toggleSave(for: book)
                }) {
                    Label(isSaved ? "Saved" : "Save", systemImage: isSaved ? "bookmark.fill" : "bookmark")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(isSaved ? Color.gray : Color.primary)
                        .foregroundColor(Color(UIColor.systemBackground))
                        .cornerRadius(10)
                }
                .padding(.horizontal)
                
                VStack(alignment: .leading, spacing: 10) {
                    Text("Synopsis")
                        .font(.headline)
                    Text(book.synopsis)
                        .font(.body)
                        .foregroundColor(.secondary)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding()
            }
        }
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        BookDetailView(book: Book(
            title: "The Swift Programming Language",
            author: "Apple",
            coverIcon: "swift",
            pageCount: 1000,
            synopsis: "The official guide to Swift. A must-read for iOS developers."
        ))
    }
    .environmentObject(BookViewModel())
}
