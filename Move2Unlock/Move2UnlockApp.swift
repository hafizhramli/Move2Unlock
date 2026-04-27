//
//  Move2UnlockApp.swift
//  Move2Unlock
//
//  Created by Hafizh Ramli on 10/04/26.
//

import SwiftUI
import FamilyControls

@main
struct Move2UnlockApp: App {
    @StateObject private var sessionManager = SessionManager()
    @StateObject private var familyControlsManager = FamilyControlsManager.shared
    
    var body: some Scene {
        WindowGroup {
            MainTabView()
                .environmentObject(sessionManager)
                .environmentObject(familyControlsManager)
                .onAppear {
                    familyControlsManager.requestAuthorization()
                }
        }
    }
}

#Preview {
    MainTabView()
}
