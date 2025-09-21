//
//  WishStorageProtocol.swift
//  nmrusanovPW2
//
//  Created by Nick on 25.03.2026.
//


import Foundation

protocol WishStorageProtocol {
    func loadWishes() -> [Wish]
    func saveWishes(_ wishes: [Wish])
    func addWish(_ wish: Wish)
    func updateWish(id: UUID, newText: String)
    func deleteWish(id: UUID)
}

final class WishStorage: WishStorageProtocol {
    private enum Keys {
        static let wishes = "stored_wishes"
    }
    
    private let storage = UserDefaultsCodableStorage()
    
    func loadWishes() -> [Wish] {
        storage.load([Wish].self, forKey: Keys.wishes) ?? []
    }
    
    func saveWishes(_ wishes: [Wish]) {
        storage.save(wishes, forKey: Keys.wishes)
    }
    
    func addWish(_ wish: Wish) {
        var wishes = loadWishes()
        wishes.insert(wish, at: 0)
        saveWishes(wishes)
    }
    
    func updateWish(id: UUID, newText: String) {
        var wishes = loadWishes()
        guard let index = wishes.firstIndex(where: { $0.id == id }) else { return }
        wishes[index].text = newText
        saveWishes(wishes)
    }
    
    func deleteWish(id: UUID) {
        var wishes = loadWishes()
        wishes.removeAll { $0.id == id }
        saveWishes(wishes)
    }
}