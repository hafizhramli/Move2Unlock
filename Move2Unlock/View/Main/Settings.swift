//
//  Home.swift
//  Move2Unlock
//
//  Created by Hafizh Ramli on 12/04/26.
//
import SwiftUI
import FamilyControls

struct Settings: View {
    @EnvironmentObject var familyControlsManager: FamilyControlsManager
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color(white: 0.92).edgesIgnoringSafeArea(.all)
                
                VStack {
                    ScrollView(showsIndicators: false) {
                        VStack(spacing: 16) {
                            // Header
                            Text("Settings")
                                .font(.largeTitle.bold())
                                .frame(maxWidth: .infinity, alignment: .leading)
                            
                            // Time Screen Card
                            ScreenTimeLimits()
                            
                            // Session Status Card
                            RewardThresholds()
                            
                            // Time Until Reset Card
                            ScheduleManagement()
                            
                            // Data View App Lock
                            LockApp()
                        }
                        .padding(.horizontal, 20)
                        .padding(.top, 20)
                        .padding(.bottom, 10)
                    }
                }
            }
        }
    }
}

#Preview {
    Settings()
        .environmentObject(FamilyControlsManager.shared)
}

