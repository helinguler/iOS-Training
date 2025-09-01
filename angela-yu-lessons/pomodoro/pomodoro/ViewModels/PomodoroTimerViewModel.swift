//
//  PomodoroTimerViewModel.swift
//  pomodoro
//
//  Created by Helin Güler on 30.05.2025.
//

import SwiftUI

class PomodoroTimerViewModel: ObservableObject {
    @Published var remainingSeconds: Int? = nil
    @Published var isRunning: Bool = false
    
    private var timer: Timer?
   var onFinish: (() -> Void)?

    func start(durationMinutes: Int) {
        //print("⏳ Timer başlıyor: \(durationMinutes) dakika")
        //print("🟢 Başladı, isRunning = \(self.isRunning)")
       
        self.remainingSeconds = durationMinutes * 60
        self.isRunning = true
        
        // Yeni bir zamanlayıcı başlatmadan önce, varsa eski zamanlayıcıyı iptal et.
        timer?.invalidate()
        
        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { _ in
            self.tick()
        }
    }

    func tick() {
        guard let current = remainingSeconds else { return }

        if current > 0 {
            self.remainingSeconds = current - 1
            //print("⏱ Kalan süre: \(remainingSeconds!) sn")
        } else {
            timer?.invalidate()
            /*
            self.isRunning = false
            self.remainingSeconds = nil
             */
            stop()
            self.onFinish?()
            print("✅ Süre bitti!")
        }
    }

    func stop() {
        self.isRunning = false
        self.remainingSeconds = nil
                
    }
    
}
