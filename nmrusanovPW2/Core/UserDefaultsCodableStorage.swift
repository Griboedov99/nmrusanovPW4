//
//  UserDefaultsCodableStorage.swift
//  nmrusanovPW2
//
//  Created by Nick on 25.03.2026.
//


import Foundation

final class UserDefaultsCodableStorage {
    private let userDefaults: UserDefaults
    
    init(userDefaults: UserDefaults = .standard) {
        self.userDefaults = userDefaults
    }
    
    func save<T: Encodable>(_ value: T, forKey key: String) {
        do {
            let data = try JSONEncoder().encode(value)
            userDefaults.set(data, forKey: key)
        } catch {
            print("Failed to save value for key \(key): \(error)")
        }
    }
    
    func load<T: Decodable>(_ type: T.Type, forKey key: String) -> T? {
        guard let data = userDefaults.data(forKey: key) else { return nil }
        
        do {
            return try JSONDecoder().decode(type, from: data)
        } catch {
            print("Failed to load value for key \(key): \(error)")
            return nil
        }
    }
}