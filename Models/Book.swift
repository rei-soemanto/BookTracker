//
//  Book.swift
//  BookTracker
//
//  Created by Rei Soemanto on 05/03/26.
//

import Foundation

struct Book: Identifiable {
    let id = UUID()
    let title: String
    let author: String
    let coverIcon: String
    let pageCount: Int
    let synopsis: String
    var isSaved: Bool = false
}
