//
//  RetangleGlass.swift
//  Move2Unlock
//
//  Created by Hafizh Ramli on 18/04/26.
//
import SwiftUI

struct GlassCardView: View {
    var body: some View {
        Rectangle()
            .fill(.ultraThinMaterial) // Ini memberikan efek blur transparan
            .frame(width: 50, height: 50)
            .cornerRadius(15)
            .overlay(
                RoundedRectangle(cornerRadius: 20)
                    .stroke(Color.white.opacity(0.2), lineWidth: 1) // Garis tepi tipis agar terlihat seperti kaca
            )
            .shadow(color: Color.black.opacity(0.1), radius: 10, x: 0, y: 10)
    }
}

#Preview {
    GlassCardView()
}
