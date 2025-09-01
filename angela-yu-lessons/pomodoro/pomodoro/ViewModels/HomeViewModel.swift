//
//  HomeViewModel.swift
//  pomodoro
//
//  Created by Helin Güler on 30.05.2025.
//

import SwiftUI

class HomeViewModel: ObservableObject {
    @Published var revealedCount = 0
    @Published var durationMinutes = 25
    @Published var timer = PomodoroTimerViewModel()
    
    let maxHexCount = 3

    var canRevealMore: Bool {
        revealedCount < maxHexCount - 1
    }

    func revealNext() {
        if canRevealMore {
            revealedCount += 1
        }
    }
    
    func startOrStopPomodoro() {
        if timer.isRunning {
            timer.stop()
            print("🟥 Pomodoro durduruldu")
        } else {
            timer.start(durationMinutes: durationMinutes)
            print("🟢 Pomodoro başladı")
        }
    }

    func reset() {
        timer.stop()
        durationMinutes = 25
    }
}
