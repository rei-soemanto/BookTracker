//
//  AppRouter.swift
//  BookTracker
//
//  Created by Rei Soemanto on 05/03/26.
//

import Foundation
internal import Combine

class AppRouter: ObservableObject {
    @Published var isAuthenticated: Bool = false
    @Published var selectedTab: Int = 0
}
