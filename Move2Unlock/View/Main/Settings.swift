//
//  Home.swift
//  Move2Unlock
//
//  Created by Hafizh Ramli on 12/04/26.
//
import SwiftUI

struct Settings: View {
    @State private var stepCount: Int = 432
    @State private var timeScreen: Int = 15
    @State private var startSleep: Int = 22
    @State private var endSleep: Int = 6
    @State private var startWork: Int = 9
    @State private var endWork: Int = 17
    
    private var currentDateString: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "E, d MMM yyyy"
        formatter.locale = Locale(identifier: "id_ID")
        return formatter.string(from: Date())
    }
    
    var body: some View {
        NavigationStack {
            ScrollView(showsIndicators: false) {
            VStack(spacing: 10) {
                // Bagian Teks Header (Tetap kiri)
                VStack(alignment: .leading) {
                    Text("Move2Unlock")
                        .font(.title .bold())
                    Text(currentDateString)
                        .font(.headline .bold())
                        .foregroundColor(.secondary)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                
                // Bagian Card (Berada di Tengah / Center)
                VStack(alignment: .center, spacing: 16) {
                    HStack(spacing: 16) {
                        DataViewSettings(value: $stepCount, subtitle: "Steps", title: "Step Count", stepperType: .step)
                        DataViewSettings(value: $timeScreen, subtitle: "Minutes", title: "Time Screen", stepperType: .screen)
                    }
                    HStack(spacing: 16) {
                        DataViewSettings(value: $startSleep, subtitle: "", title: "Start Sleep", stepperType: .time)
                        DataViewSettings(value: $endSleep, subtitle: "", title: "End Sleep", stepperType: .time)
                    }
                    HStack(spacing: 16) {
                        DataViewSettings(value: $startWork, subtitle: "", title: "Start Work", stepperType: .time)
                        DataViewSettings(value: $endWork, subtitle: "", title: "End Work", stepperType: .time)
                    }
                    DataViewAppLockSettings()
                }
            }
            }
            .padding(.horizontal, 20)
            .padding(.top, 20) // Safe space padding for top
        }
    }
}


#Preview{
    Settings()
}
