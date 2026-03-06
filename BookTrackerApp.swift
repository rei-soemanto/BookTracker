//
//  BookTracker.swift
//  BookTracker
//
//  Created by Rei Soemanto on 05/03/26.
//

import SwiftUI

@main
struct BookTrackerApp: App {
    @StateObject private var appRouter = AppRouter()
    @StateObject private var bookViewModel = BookViewModel()
    
    var body: some Scene {
        WindowGroup {
            if appRouter.isAuthenticated {
                MainTabView()
                    .environmentObject(appRouter)
                    .environmentObject(bookViewModel)
            } else {
                LoginView()
                    .environmentObject(appRouter)
            }
        }
    }
}
