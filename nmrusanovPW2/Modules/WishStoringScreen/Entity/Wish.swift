//
//  Wish.swift
//  nmrusanovPW2
//
//  Created by Nick on 28.10.2025.
//

import UIKit

// MARK: - Wish container

struct Wish: Codable, Equatable, Identifiable {
    let id: UUID
    var text: String
    let createdAt: Date
    
    init(id: UUID = UUID(), text: String, createdAt: Date = Date()) {
        self.id = id
        self.text = text
        self.createdAt = createdAt
    }
}
