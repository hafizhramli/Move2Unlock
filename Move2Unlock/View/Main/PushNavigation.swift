import SwiftUI

struct AppItem: Identifiable {
    let id = UUID()
    let name: String
    let icon: String
    var isEnabled: Bool
}

struct PushNavigation: View {
    @Environment(\.dismiss) var dismiss
    
    // Data list aplikasi
    @State private var apps: [AppItem] = [
        AppItem(name: "Instagram", icon: "instagram", isEnabled: true),
        AppItem(name: "Tik Tok", icon: "tiktok", isEnabled: true),
        AppItem(name: "X", icon: "x", isEnabled: true),
        AppItem(name: "Facebook", icon: "facebook", isEnabled: false),
        AppItem(name: "Discord", icon: "discord", isEnabled: false)
    ]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            
            // Tombol Back
            HStack {
                BackButton {
                    dismiss()
                }
                Spacer()
            }
            .padding(.horizontal, 20)
            .padding(.top, 10)
            
            // Judul Halaman
            Text("App List")
                .font(.largeTitle)
                .bold()
                .padding(.horizontal, 20)
                .padding(.top, 20)
                .padding(.bottom, 30)
            
            // Daftar Aplikasi
            ScrollView(showsIndicators: false) {
                VStack(spacing: 24) {
                    ForEach($apps) { $app in
                        HStack(spacing: 16) {
                            
                            // Ikon di atas GlassCardView
                            ZStack {
                                GlassCardView()
                                Image(app.icon)
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 30, height: 30)
                            }
                            
                            // Nama Aplikasi
                            Text(app.name)
                                .font(.system(size: 18, weight: .medium))
                            
                            Spacer()
                            
                            // Toggle
                            Toggle("", isOn: $app.isEnabled)
                                .labelsHidden()
                        }
                    }
                }
                .padding(.horizontal, 20)
            }
            
        }
        // Background menggunakan abu-abu muda supaya GlassCardView terlihat memukau
        .background(Color(.systemGray6).ignoresSafeArea())
        .navigationBarHidden(true)
    }
}

#Preview {
    PushNavigation()
}
