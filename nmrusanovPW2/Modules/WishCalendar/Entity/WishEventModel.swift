//
//  WishEventModel.swift
//  nmrusanovPW2
//
//  Created by Nick on 05.03.2026.
//


import Foundation

struct WishEventModel: Codable, Equatable, Identifiable {
    let id: UUID
    let title: String
    let description: String
    let startDate: String
    let endDate: String
    
    init(
        id: UUID = UUID(),
        title: String,
        description: String,
        startDate: String,
        endDate: String
    ) {
        self.id = id
        self.title = title
        self.description = description
        self.startDate = startDate
        self.endDate = endDate
    }
}
