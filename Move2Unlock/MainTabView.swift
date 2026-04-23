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
            Home()
                .tabItem {
                    Label("Home", systemImage: "house")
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
