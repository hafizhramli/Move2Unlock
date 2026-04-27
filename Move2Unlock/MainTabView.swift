//
//  Untitled.swift
//  Move2Unlock
//
//  Created by Hafizh Ramli on 17/04/26.
//
import SwiftUI
import FamilyControls

struct MainTabView: View {
    var body: some View {
        TabView {
            ScreenTime()
                .tabItem {
                    Label("Screen Time", systemImage: "hourglass")
                }
            
            Activity()
                .tabItem {
                    Label("Activity", systemImage: "figure.walk")
                }
            
            Settings()
                .tabItem {
                    Label("Settings", systemImage: "gearshape")
                }
        }
    }
}

#Preview {
    MainTabView()
        .environmentObject(SessionManager())
        .environmentObject(FamilyControlsManager.shared)
}
