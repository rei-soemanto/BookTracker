//
//  SavedBooksView.swift
//  BookTracker
//
//  Created by Rei Soemanto on 05/03/26.
//

import SwiftUI

struct SavedBooksView: View {
    @EnvironmentObject var viewModel: BookViewModel
    
    var body: some View {
        NavigationStack {
            Group {
                if viewModel.savedBooks.isEmpty {
                    VStack {
                        Image(systemName: "bookmark")
                            .font(.largeTitle)
                            .foregroundColor(.gray)
                        Text("Your saved list is empty.")
                            .foregroundColor(.gray)
                            .padding(.top, 5)
                    }
                } else {
                    List {
                        ForEach(viewModel.savedBooks) { book in
                            ZStack {
                                NavigationLink(destination: BookDetailView(book: book)) {
                                    EmptyView()
                                }
                                .opacity(0)
                                
                                BookRowView(book: book)
                                    .overlay(alignment: .trailing) {
                                        Button(action: {
                                            withAnimation {
                                                viewModel.toggleSave(for: book)
                                            }
                                        }) {
                                            Image(systemName: "trash")
                                                .font(.body)
                                                .foregroundColor(.red)
                                                .frame(width: 36, height: 36)
                                                .background(Color.red.opacity(0.15))
                                                .cornerRadius(8)
                                                .padding(.trailing, 15)
                                        }
                                        .buttonStyle(BorderlessButtonStyle())
                                    }
                            }
                            .listRowSeparator(.hidden)
                            .listRowBackground(Color.clear)
                            .listRowInsets(EdgeInsets(top: 6, leading: 16, bottom: 6, trailing: 16))
                        }
                    }
                    .listStyle(PlainListStyle())
                }
            }
            .navigationTitle("Saved")
        }
    }
}

#Preview {
    SavedBooksView()
        .environmentObject(AppRouter())
        .environmentObject(BookViewModel())
}
