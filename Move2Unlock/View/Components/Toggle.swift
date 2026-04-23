//
//  Toggle.swift
//  Move2Unlock
//
//  Created by Hafizh Ramli on 18/04/26.
//

import SwiftUI

import SwiftUI

struct CustomToggle: View {
    let title: String
    let icon: String
    let tintColor: Color
    @Binding var isOn: Bool // Menggunakan @Binding agar status sinkron dengan View utama

    var body: some View {
        Toggle(isOn: $isOn) {
            HStack(spacing: 12) {
                // Lingkaran ikon di samping teks
                Image(systemName: icon)
                    .foregroundColor(isOn ? tintColor : .gray)
                    .font(.system(size: 18, weight: .bold))
                    .frame(width: 32, height: 32)
                    .background(isOn ? tintColor.opacity(0.1) : Color.gray.opacity(0.1))
                    .clipShape(Circle())

                Text(title)
                    .font(.headline)
                    .foregroundColor(.white)
            }
        }
        .tint(tintColor) // Warna saat sakelar menyala
        .padding()
        .background(.ultraThinMaterial) // Efek Glassmorphism
        .cornerRadius(15)
        .overlay(
            RoundedRectangle(cornerRadius: 15)
                .stroke(Color.white.opacity(0.1), lineWidth: 1)
        )
    }
}

#Preview {
    CustomToggle(title: "Title", icon: "lock", tintColor: .blue, isOn: .init(get: { false }, set: { _ in }))
}
