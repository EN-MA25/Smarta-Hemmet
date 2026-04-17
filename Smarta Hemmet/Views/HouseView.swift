//
//  HouseView.swift
//  Smarta Hemmet
//
//  Created by Erik on 2026-04-15.
//

import SwiftUI

struct HouseView: View {
    
    @State private var homeViewModel = HomeViewModel()
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(homeViewModel.rooms) { room in
                    NavigationLink("\(room.name): \(room.temperature)°C") {
                        RoomView(room: room)
                    }
                }
            }
        }
        .environment(homeViewModel)
    }
}

#Preview {
    HouseView()
}
