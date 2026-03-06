//
//  ExploreView.swift
//  BookTracker
//
//  Created by Rei Soemanto on 05/03/26.
//

import SwiftUI

struct ExploreView: View {
    @EnvironmentObject var viewModel: BookViewModel
    @State private var searchText = ""
    
    var filteredBooks: [Book] {
        if searchText.isEmpty {
            return viewModel.allBooks
        } else {
            return viewModel.allBooks.filter { $0.title.localizedCaseInsensitiveContains(searchText) || $0.author.localizedCaseInsensitiveContains(searchText) }
        }
    }
    
    var body: some View {
        NavigationStack {
            List(filteredBooks) { book in
                ZStack {
                    BookRowView(book: book)
                        .overlay(alignment: .trailing) {
                            Button(action: {
                                withAnimation {
                                    viewModel.toggleSave(for: book)
                                }
                            }) {
                                Image(systemName: "chevron.right")
                                    .foregroundColor(Color(.systemGray3))
                                    .font(.subheadline)
                                    .padding()
                            }
                            .buttonStyle(BorderlessButtonStyle())
                        }
                    
                    NavigationLink(destination: BookDetailView(book: book)) {
                        EmptyView()
                    }
                    .opacity(0)
                }
                .listRowSeparator(.hidden)
                .listRowBackground(Color.clear)
                .listRowInsets(EdgeInsets(top: 10, leading: 16, bottom: 10, trailing: 16))
            }
            .listStyle(PlainListStyle())
            .navigationTitle("Explore")
            .searchable(text: $searchText, placement: .navigationBarDrawer(displayMode: .always), prompt: "Search titles or authors")
        }
    }
}

#Preview {
    ExploreView()
        .environmentObject(AppRouter())
        .environmentObject(BookViewModel())
}
