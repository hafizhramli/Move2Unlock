//
//  HomeView.swift
//  Move2Unlock
//
//  Created by Hafizh Ramli on 12/04/26.
//

import SwiftUI

struct SplashView: View {
    var body: some View {
        NavigationStack {
                VStack(spacing: 30) {
                    Text("Discover your potential with Move2Unlock")
                        .font(.system(size: 32))
                        .bold()
                        .frame(width:350)
                    Image("run")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 300, height: 300)
                    Spacer()
                    // Memasukkan component ButtonView dari folder components
                    ButtonView(title: "Simpan Perubahan"){
                        print("Button Clicked!")
                        }
                    Spacer()
                    }
                    .padding(EdgeInsets(top: 120, leading: 50, bottom: 50, trailing: 50))
            
        }
    }
}

#Preview {
    SplashView()
}
