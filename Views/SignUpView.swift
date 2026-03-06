//
//  SignUpView.swift
//  BookTracker
//
//  Created by Rei Soemanto on 05/03/26.
//

import SwiftUI

struct SignUpView: View {
    @EnvironmentObject var appRouter: AppRouter
    @Environment(\.dismiss) var dismiss
    @State private var fullName = ""
    @State private var username = ""
    @State private var password = ""
    
    var body: some View {
        VStack(spacing: 20) {
            Spacer()
            
            Image(systemName: "book.pages")
                .font(.system(size: 60))
            Text("BookApp")
                .font(.largeTitle)
                .fontWeight(.bold)
            
            VStack(spacing: 15) {
                TextField("Full Name", text: $fullName)
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(10)
                TextField("Username", text: $username)
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(10)
                SecureField("Password", text: $password)
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(10)
            }
            .padding(.horizontal, 40)
            .padding(.top, 30)
            
            Button(action: {
                appRouter.isAuthenticated = true
            }) {
                Text("Register") 
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.primary)
                    .foregroundColor(Color(UIColor.systemBackground))
                    .cornerRadius(10)
            }
            .padding(.horizontal, 40)
            .padding(.top, 10)
            
            Spacer()
            
            NavigationLink(destination: LoginView()) {
                Text("Already have an account? ")
                Text("Sign In").bold().foregroundColor(.black)
            }
            .font(.default)
            .foregroundColor(.secondary)
            .padding(.bottom, 20)
        }
        .navigationBarHidden(true)
    }
}

#Preview {
    SignUpView()
}
