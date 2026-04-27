//
//  Dashboard.swift
//  Move2Unlock
//
//  Created by Hafizh Ramli on 23/04/26.
//
import SwiftUI

struct ScreenTime: View {
    var body: some View {
        ZStack {
            Color(white: 0.92).edgesIgnoringSafeArea(.all)
            
            VStack {
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 16) {
                        // Header
                        Text("Screen Time")
                            .font(.largeTitle.bold())
                            .frame(maxWidth: .infinity, alignment: .leading)
                        
                        // Time Screen Card
                        CardTimeScreen(usedMinutes: 35, totalMinutes: 120)
                        
                        // Session Status Card
                        SessionStatus()
                        
                        // Time Until Reset Card
                        ResetTime()
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 20)
                    .padding(.bottom, 10)
                }
            }
        }
    }
}

#Preview {
    ScreenTime()
        .environmentObject(SessionManager())
}
