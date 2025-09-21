//
//  CalendarManaging.swift
//  nmrusanovPW2
//
//  Created by Nick on 25.03.2026.
//


import Foundation

protocol CalendarManaging {
    func create(eventModel: CalendarEventModel) -> Bool
    func create(eventModel: CalendarEventModel, completion: ((Bool) -> Void)?)
}