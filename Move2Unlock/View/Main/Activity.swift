//
//  Activity.swift
//  Move2Unlock
//
//  Created by Hafizh Ramli on 23/04/26.
//
import SwiftUI

struct Activity: View {
    var body: some View {
        ZStack {
            Color(white: 0.92).edgesIgnoringSafeArea(.all)
            
            VStack {
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 16) {
                        // Header
                        Text("Activity")
                            .font(.largeTitle.bold())
                            .frame(maxWidth: .infinity, alignment: .leading)
                        
                        // Step to Unlock Card
                        StepUnlock()
                        
                        // Daily Step Card
                        DailyStep()
                        
                        // Daily Routine Card
                        DailyRoutine()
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
    Activity()
        .environmentObject(SessionManager())
}
