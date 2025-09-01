//
//  TimePickerView.swift
//  pomodoro
//
//  Created by Helin Güler on 30.05.2025.
//

import SwiftUI

struct TimePickerView: View {
    @Binding var durationMinutes: Int
    @ObservedObject var timer: PomodoroTimerViewModel
    var remainingSeconds: Int?

    // Computed Property Yapısı
    var displayedTime: String {
        let totalSeconds = timer.remainingSeconds ?? (durationMinutes * 60)
        let hours = totalSeconds / 3600
        let minutes = (totalSeconds % 3600) / 60
        let seconds = totalSeconds % 60
        
        return String(format: "%02d:%02d:%02d", hours, minutes, seconds)
    }

    var body: some View {
        VStack(spacing: 16) {
            //Text("Pomodoro Süresi")
            //.font(.headline)
            //.foregroundColor(.gray)

            HStack(spacing: 30) {
                if !timer.isRunning {
                        //MARK: Azaltma Butonu
                        Button(action: {
                            if durationMinutes > 5 {
                                durationMinutes -= 5
                            }
                            // MARK: Test için konuldu. SİLİNECEK
                            else if durationMinutes > 1 {
                                durationMinutes -= 1
                            }
                        }) {
                            Image(systemName: "chevron.down")
                                .font(.system(size: 30))
                        }
                    }

                    Text(displayedTime)
                        .font(.system(size: 45, weight: .thin, design: .monospaced))
                        .frame(minWidth: 200)

                    if !timer.isRunning {
                        //MARK: Arttırma Butonu
                        Button(action: {
                            if durationMinutes < 180 {
                                durationMinutes += 5
                            }
                        }) {
                            Image(systemName: "chevron.up")
                                .font(.system(size: 30))
                        }
                    }
            }
        }
    }
}
