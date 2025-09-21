//
//  WishEventStorageProtocol.swift
//  nmrusanovPW2
//
//  Created by Nick on 25.03.2026.
//


import Foundation

protocol WishEventStorageProtocol {
    func loadEvents() -> [WishEventModel]
    func saveEvents(_ events: [WishEventModel])
    func addEvent(_ event: WishEventModel)
    func deleteEvent(id: UUID)
}

final class WishEventStorage: WishEventStorageProtocol {
    private enum Keys {
        static let events = "stored_wish_events"
    }
    
    private let storage = UserDefaultsCodableStorage()
    
    func loadEvents() -> [WishEventModel] {
        storage.load([WishEventModel].self, forKey: Keys.events) ?? []
    }
    
    func saveEvents(_ events: [WishEventModel]) {
        storage.save(events, forKey: Keys.events)
    }
    
    func addEvent(_ event: WishEventModel) {
        var events = loadEvents()
        events.insert(event, at: 0)
        saveEvents(events)
    }
    
    func deleteEvent(id: UUID) {
        var events = loadEvents()
        events.removeAll { $0.id == id }
        saveEvents(events)
    }
}