//
//  HomeView.swift
//  BookTracker
//
//  Created by Rei Soemanto on 05/03/26.
//

import SwiftUI

struct HomeView: View {
    @EnvironmentObject var appRouter: AppRouter
    @EnvironmentObject var viewModel: BookViewModel
    
    var body: some View {
        NavigationStack {
            VStack(alignment: .leading) {
                
                VStack(alignment: .leading, spacing: 4) {
                    Text("Welcome back, User")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                    
                    Text("Your Library")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                }
                .padding(.horizontal)
                .padding(.top, 10)
                
                if viewModel.savedBooks.isEmpty {
                    VStack {
                        Image(systemName: "bookmark.slash")
                            .font(.largeTitle)
                            .foregroundColor(.gray)
                        Text("No books saved yet.")
                            .padding(.top, 5)
                            .bold(true)
                        Button("Discover Books") {
                            appRouter.selectedTab = 1
                        }
                        .buttonStyle(.borderedProminent)
                        .tint(Color(.systemGray5))
                        .foregroundColor(.primary)
                        .padding(.top, 10)
                        .bold()
                        Spacer()
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.top, 50)
                } else {
                    VStack(alignment: .leading) {
                        HStack {
                            Text("Recently Saved") 
                                .font(.title2)
                                .bold()
                            
                            Spacer()
                            
                            Text("\(viewModel.savedBooks.count) Books")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                        .padding()

                        let columns = [
                            GridItem(.flexible(), spacing: 15),
                            GridItem(.flexible(), spacing: 15)
                        ]

                        ScrollView(.vertical, showsIndicators: false) {
                            LazyVGrid(columns: columns, spacing: 20) {
                                ForEach(viewModel.savedBooks.prefix(4)) { book in
                                    VStack(alignment: .leading) {
                                        Image(systemName: book.coverIcon)
                                            .font(.largeTitle)
                                            .frame(maxWidth: .infinity)
                                            .frame(height: 240)
                                            .background(Color(.systemGray6))
                                            .cornerRadius(10)
                                        
                                        Spacer()
                                        
                                        Text(book.title)
                                            .font(.title3)
                                            .bold()
                                            .lineLimit(2)
                                        
                                        Text(book.author)
                                            .font(.default)
                                            .foregroundColor(Color(.secondaryLabel))
                                    }
                                }
                            }
                            .padding(.horizontal)
                            .padding(.bottom, 20)
                        }
                        
                        Button("View All Saved") {
                            appRouter.selectedTab = 2
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .bold()
                        .foregroundColor(.black)
                        .background(Color(.systemGray6))
                        .cornerRadius(10)
                        .padding()
                        
                        Spacer()
                    }
                }
            }
        }
    }
}

#Preview {
    HomeView()
        .environmentObject(AppRouter())
        .environmentObject(BookViewModel())
}
