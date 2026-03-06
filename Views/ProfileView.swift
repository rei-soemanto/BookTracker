//
//  ProfileView.swift
//  BookTracker
//
//  Created by Rei Soemanto on 05/03/26.
//

import SwiftUI

struct ProfileView: View {
    @EnvironmentObject var appRouter: AppRouter
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                ZStack {
                    Circle()
                        .fill(Color(.systemGray6))
                        .frame(width: 100, height: 100)
                    Image(systemName: "person")
                        .font(.system(size: 50))
                        .foregroundColor(.black)
                        .padding()
                }
                .padding(.top, 40)
                
                VStack(spacing: 5) {
                    Text("John Doe")
                        .font(.title2)
                        .fontWeight(.bold)
                    Text(verbatim: "john.doe@example.com")
                        .foregroundColor(.gray)
                }
                
                Text("Avid reader. Tech enthusiast. Swift developer.") 
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 40)
                    .foregroundColor(.gray)
                
                Spacer()
                
                Button(action: {
                    appRouter.isAuthenticated = false
                    appRouter.selectedTab = 0
                }) {
                    Text("Sign Out")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .bold()
                        .background(Color.red.opacity(0.1))
                        .foregroundColor(.red)
                        .cornerRadius(10)
                }
                .padding(.horizontal)
                .padding(.bottom, 30)
            }
            .navigationTitle("Profile")
        }
    }
}

#Preview {
    ProfileView()
}
