//
//  RoomView.swift
//  Smarta Hemmet
//
//  Created by Erik on 2026-04-15.
//

import SwiftUI

struct RoomView: View {
    @Environment(HomeViewModel.self) private var viewModel
    
    var room: Room

    private var temperatureTextColor: Color {
        switch viewModel.temperatureColor(for: room) {
        case .red:
            Color.red
        case .green:
            Color.green
        case .blue:
            Color.blue
        default:
            Color.orange
        }
    
    }

    var body: some View {
        VStack(spacing: 20) {
            Text("Det är \(viewModel.temperature(for: room)) grader")
                .foregroundStyle(temperatureTextColor)

            Button("Öka Temperaturen") {
                viewModel.increaseTemp(for: room)
            }
            .disabled(!viewModel.canIncreaseTemp(for: room))

            Button("Minska Temperaturen") {
                viewModel.decreaseTemp(for: room)
            }
            .disabled(!viewModel.canDecreaseTemp(for: room))
        }

    }
}

