//
//  ContentView.swift
//  BookTracker
//
//  Created by Rei Soemanto on 05/03/26.
//

import SwiftUI

struct ContentView: View {
    @EnvironmentObject var appRouter: AppRouter
    
    var body: some View {
        Group {
            if appRouter.isAuthenticated {
                MainTabView()
            } else {
                LoginView()
            }
        }
    }
}

#Preview {
    ContentView()
        .environmentObject(AppRouter())
        .environmentObject(BookViewModel())
}
