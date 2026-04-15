//
//  Home.swift
//  Move2Unlock
//
//  Created by Hafizh Ramli on 12/04/26.
//
import SwiftUI

struct Home: View {
    var body: some View {
        VStack(alignment: .leading) {
            
            Text("Move2Unlock")
                .font(.system(size: 32, weight: .bold))
            Text("Tue, 12 Apr 2021")
                .font(.system(size: 18, weight: .regular))
            
            VStack(spacing: 16) {
                HStack(spacing: 16) {
                    DataView(subtitle: "Steps", title: "Step Count")
                    DataView(subtitle: "Minutes", title: "Time Screen")
                }
                HStack(spacing: 16) {
                    DataView(subtitle: "", title: "Start Sleep")
                    DataView(subtitle: "", title: "End Sleep")
                }
                HStack(spacing: 16) {
                    DataView(subtitle: "", title: "Start Work")
                    DataView(subtitle: "", title: "End Work")
                }
                DataView()
            }
            
            
            
        }
    }
}

#Preview{
    Home()
}
