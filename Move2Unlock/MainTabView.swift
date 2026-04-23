//
//  Untitled.swift
//  Move2Unlock
//
//  Created by Hafizh Ramli on 17/04/26.
//
import SwiftUI

struct MainTabView: View {
    var body: some View {
        TabView {
            Dashboard()
                .tabItem {
                    Label("Dashboard", systemImage: "heart.fill")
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
}
