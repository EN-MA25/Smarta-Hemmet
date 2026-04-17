//
//  HomeViewModel.swift
//  Smarta Hemmet
//
//  Created by Erik on 2026-04-15.
//

import Foundation

@Observable
class HomeViewModel {

    var rooms = [
        Room(name: "Kök", temperature: 20),
        Room(name: "Vardagsrum", temperature: 22),
        Room(name: "Sovrum", temperature: 18),
    ]

    func temperatureColor(for room: Room) -> TemperatureColor? {
        guard let index = rooms.firstIndex(where: { $0.id == room.id }) else { return nil }
        if rooms[index].temperature < 18 {
            return .blue
        } else if rooms[index].temperature <= 24 {
            return .green
        } else {
            return .red
        }

    }

    func canIncreaseTemp(for room: Room) -> Bool {
        guard let index = rooms.firstIndex(where: { $0.id == room.id }) else { return false }
        return rooms[index].temperature < 30
    }

    func canDecreaseTemp(for room: Room) -> Bool {
        guard let index = rooms.firstIndex(where: { $0.id == room.id }) else { return false }
        return rooms[index].temperature > 15
    }

    func temperature(for room: Room) -> Int {
        guard let index = rooms.firstIndex(where: { $0.id == room.id }) else { return 0 }
        return rooms[index].temperature
    }

    func increaseTemp(for room: Room) {
        guard let index = rooms.firstIndex(where: { $0.id == room.id }) else { return }
        if rooms[index].temperature >= 30 { return }
        rooms[index].temperature += 1
    }

    func decreaseTemp(for room: Room) {
        guard let index = rooms.firstIndex(where: { $0.id == room.id }) else { return }
        if rooms[index].temperature <= 15 { return }
        rooms[index].temperature -= 1
    }

}
