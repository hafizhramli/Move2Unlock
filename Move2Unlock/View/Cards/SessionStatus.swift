import SwiftUI

struct SessionStatus: View {
    var title: String = "Session Status"
    var statusTitle: String = "No activity session"
    var statusSubtitle: String = "walk 1,000 steps to unlock 15 minutes"
    var isLocked: Bool = true
    
    var body: some View {
        HStack(alignment: .center) {
            // Left Content Module
            VStack(alignment: .leading, spacing: 20) {
                // Header (Lock & Title)
                HStack(spacing: 8) {
                    Image(systemName: isLocked ? "lock.fill" : "lock.open.fill")
                    Text(title)
                }
                .font(.title2.bold())
                
                // Status Description
                VStack(alignment: .leading, spacing: 6) {
                    Text(statusTitle)
                        .font(.title3.bold())
                    
                    Text(statusSubtitle)
                        .font(.subheadline)
                        .fontWeight(.bold)
                        .foregroundColor(.gray)
                }
            }
            
            Spacer(minLength: 16)
            
            // Right Content Module (Social App Grid)
            VStack(spacing: 8) {
                HStack(spacing: 8) {
                    IconGlassBox(imageName: "instagram")
                    IconGlassBox(imageName: "tiktok")
                }
                HStack(spacing: 8) {
                    IconGlassBox(imageName: "x")
                    IconGlassBox(systemName: "ellipsis")
                }
            }
        }
        .padding(.horizontal, 24)
        .padding(.vertical, 24)
        .background(
            RoundedRectangle(cornerRadius: 24)
                .fill(Color(UIColor.systemBackground))
                .shadow(color: Color.black.opacity(0.08), radius: 12, x: 0, y: 5)
        )
    }
}

// Modular helper view containing the GlassCardView logic
struct IconGlassBox: View {
    var imageName: String?
    var systemName: String?
    
    var body: some View {
        ZStack {
            // Background glass component provided by user
            GlassCardView()
            
            // Icon layout
            if let image = imageName {
                Image(image)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 32, height: 32)
                    .clipShape(RoundedRectangle(cornerRadius: 8))
            } else if let sys = systemName {
                Image(systemName: sys)
                    .font(.system(size: 18, weight: .bold))
                    .foregroundColor(.primary)
            }
        }
    }
}

#Preview {
    ZStack {
        // Subtle background specifically for preview to show off the card's drop shadow
        Color(white: 0.92).edgesIgnoringSafeArea(.all)
        
        SessionStatus()
            .padding()
    }
}
