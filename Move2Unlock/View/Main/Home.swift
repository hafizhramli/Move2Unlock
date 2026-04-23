//
//  Home.swift
//  Move2Unlock
//
//  Created by Hafizh Ramli on 15/04/26.
//

import SwiftUI

struct Home: View {
    private var currentDateString: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "E, d MMM yyyy"
        // Atur locale ke bahasa Indonesia
        // Atur locale ke bahasa Indonesia
        formatter.locale = Locale(identifier: "id_ID")
        return formatter.string(from: Date())
    }

    var body: some View {
        VStack() {
            ScrollView(showsIndicators: false) {
                VStack(spacing: 10) {
                    // Bagian Teks Header (Tetap kiri)
                    VStack(alignment: .leading) {
                        Text("Move2Unlock")
                            .font(.title .bold())
                        Text(currentDateString)
                            .font(.headline .bold())
                            .foregroundColor(.secondary)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    
                    // Bagian Card (Berada di Tengah / Center)
                    VStack(alignment: .center) {
                        DataViewStep()
                            .padding(.bottom, 10)
                            .padding(.top, 5)
                        DataViewScreen()
                            .padding(.bottom, 10)
                        DataViewSleep()
                            .padding(.bottom, 10)
                        DataViewWork()
                            .padding(.bottom, 10)
                        DataViewAppLock()
                            .padding(.bottom, 10)
                    }
                    .frame(maxWidth: .infinity, alignment: .center)
                }
                .padding(.horizontal, 20)
                .padding(.top, 20) // Safe space padding for top
            }
        }
    }
}

#Preview {
    Home()
}
