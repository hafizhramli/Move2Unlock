import SwiftUI

struct SessionStatus: View {
    @EnvironmentObject var sessionManager: SessionManager
    
    var isLocked: Bool {
        !sessionManager.isUnlocked
    }
    
    var title: String {
        "Session Status"
    }
    
    var statusTitle: String {
        if sessionManager.isUnlocked {
            return "Activity session"
        } else if sessionManager.isTracking {
            return "Walking to unlock..."
        } else {
            return "No activity session"
        }
    }
    
    var statusSubtitle: String {
        if sessionManager.isUnlocked {
            let minutesLeft = Int(ceil(Double(sessionManager.remainingRewardSeconds) / 60.0))
            return "You Have \(minutesLeft) Minutes to Access App"
        } else if sessionManager.isTracking {
            let remaining = max(0, sessionManager.targetSteps - sessionManager.currentSteps)
            return "walk \(remaining.formatted()) steps to unlock \(sessionManager.rewardMinutes) minutes"
        } else {
            return "Start a session to unlock apps"
        }
    }
    
    var progressText: String {
        if sessionManager.isUnlocked {
            let totalSeconds = sessionManager.rewardMinutes * 60
            let elapsedSeconds = max(0, totalSeconds - sessionManager.remainingRewardSeconds)
            let elapsedMinutes = elapsedSeconds / 60
            let percentage = totalSeconds > 0 ? Int((Double(elapsedSeconds) / Double(totalSeconds)) * 100) : 0
            return "Progress \(elapsedMinutes) m of \(sessionManager.rewardMinutes) m (\(percentage)%)"
        } else if sessionManager.isTracking {
            let percentage = sessionManager.targetSteps > 0 ? Int((Double(sessionManager.currentSteps) / Double(sessionManager.targetSteps)) * 100) : 0
            return "Progress \(percentage)% of 100%"
        } else {
            return "Progress 0% of 100%"
        }
    }
    
    var progressRatio: Double {
        if sessionManager.isUnlocked {
            let totalSeconds = sessionManager.rewardMinutes * 60
            return totalSeconds > 0 ? Double(totalSeconds - sessionManager.remainingRewardSeconds) / Double(totalSeconds) : 0
        } else {
            return sessionManager.targetSteps > 0 ? Double(sessionManager.currentSteps) / Double(sessionManager.targetSteps) : 0
        }
    }
    
    var body: some View {
        VStack(spacing: 20) {
            // Header & Status Title
            VStack(alignment: .leading, spacing: 16) {
                // Header (Lock & Title)
                HStack(spacing: 8) {
                    Image(systemName: isLocked ? "lock.fill" : "lock.open.fill")
                    Text(title)
                }
                .font(.title2.bold())
                
                // Status Title
                Text(statusTitle)
                    .font(.title3.bold())
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            
            // Progress Bar
            GeometryReader { geometry in
                ZStack(alignment: .leading) {
                    Capsule()
                        .fill(Color.lavenderTrack)
                        .frame(height: 24)
                    
                    Capsule()
                        .fill(Color.vibrantBlue)
                        .frame(width: max(0, geometry.size.width * progressRatio), height: 24)
                        .animation(.linear, value: progressRatio)
                }
            }
            .frame(height: 24)
            
            // Progress Text & Subtitle
            VStack(spacing: 8) {
                Text(progressText)
                    .font(.headline)
                    .fontWeight(.bold)
                
                Text(statusSubtitle)
                    .font(.subheadline)
                    .fontWeight(.bold)
                    .foregroundColor(.gray)
            }
            
            // Social App Row
            HStack(spacing: 16) {
                IconGlassBox(imageName: "instagram")
                IconGlassBox(imageName: "x")
                IconGlassBox(imageName: "tiktok")
                IconGlassBox(systemName: "ellipsis")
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
            .environmentObject(SessionManager())
    }
}
