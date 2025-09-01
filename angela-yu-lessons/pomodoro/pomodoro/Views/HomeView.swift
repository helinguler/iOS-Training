//
//  HomeView.swift
//  pomodoro
//
//  Created by Helin Güler on 30.05.2025.
//

import SwiftUI

struct HomeView: View {
    @StateObject private var viewModel = HomeViewModel()
    @ObservedObject private var timer: PomodoroTimerViewModel
    
    /*
     Bu init() kullanımı iki şeyi aynı anda başlatmak istediğimiz için gerekli:

     @StateObject olan viewModel’ı özel olarak başlatmak istiyoruz.
     Bu viewModel'ın içinden gelen timer’ı da @ObservedObject olarak atamak istiyoruz.
     Yukarıda viewModel doğrudan ve otomatik olarak yaratılır. Ama bu durumda, daha önce timer’ı ona bağlama şansı olmaz.
     */
    init() {
        let viewModel = HomeViewModel()
        self._viewModel = StateObject(wrappedValue: viewModel)
        self.timer = viewModel.timer
    }

    var body: some View {
        VStack(spacing: 40) {
            //MARK: Timer
            TimePickerView(durationMinutes: $viewModel.durationMinutes,
                               timer: timer)

            //MARK: 3D Hex Map
            SceneKitView(revealedCount: $viewModel.revealedCount)

            /*
            //MARK: Hex Butonu (bu yerini alerta bırakmalı!)
            Button("Yeni Hex Aç") {
                viewModel.revealNext()
            }
            .padding()
            .background(viewModel.canRevealMore ? Color.blue : Color.gray)
            .foregroundColor(.white)
            .cornerRadius(8)
            .disabled(!viewModel.canRevealMore)
            */
            
            //MARK: Pomodoro Başlatma Butonu
            Button(viewModel.timer.isRunning ? "Stop" : "Start") {
                    viewModel.startOrStopPomodoro()
            }
            .padding()
            .background(viewModel.timer.isRunning ? Color.red : Color.green)
            .foregroundColor(.white)
            .cornerRadius(8)
            
        }
        .padding()
        .onAppear {
            // ⬇️ TIMER BİTİNCE REVEAL ÇALIŞSIN
            timer.onFinish = {
                viewModel.revealNext()
            }
        }
    }
}
