import SwiftUI

struct StepUnlock: View {
    @AppStorage("stepsRequired") private var targetSteps: Int = 1000
    @AppStorage("timeRewardMinutes") private var rewardMinutes: Int = 15
    @EnvironmentObject var sessionManager: SessionManager
    
    var onSkip: () -> Void = {}
    
    // Remaining steps to reach the target
    var stepsRemaining: Int {
        max(0, targetSteps - sessionManager.currentSteps)
    }
    
    // Progress ratio for the bar
    var progress: Double {
        if targetSteps == 0 { return 0 }
        return Double(sessionManager.currentSteps) / Double(targetSteps)
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            // Header
            HStack {
                Text("Step to Unlock")
                    .font(.title2)
                    .fontWeight(.bold)
                Spacer()
                Image(systemName: "figure.walk")
                    .font(.system(size: 16, weight: .bold))
                    .foregroundColor(.white)
                    .padding(8)
                    .background(Color.deepPurple)
                    .clipShape(Circle())
            }
            
            // Step Count
            VStack(alignment: .leading, spacing: 4) {
                HStack(alignment: .firstTextBaseline, spacing: 8) {
                    Text("\(sessionManager.currentSteps)")
                        .font(.system(size: 48, weight: .bold))
                        .foregroundColor(Color.vibrantBlue)
                    
                    Text("of")
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(.primary)
                    
                    Text(targetSteps.formatted())
                        .font(.system(size: 48, weight: .bold))
                        .foregroundColor(Color.vibrantBlue)
                }
                
                Text("to unlock app")
                    .font(.headline)
                    .foregroundColor(.secondary)
            }
            
            // Progress Bar
            ProgressBar(progress: progress)
            
            // Action Box
            VStack(spacing: 14) {
                Text("Walk \(stepsRemaining) more step to earn \(rewardMinutes) minutes")
                    .font(.subheadline)
                    .fontWeight(.bold)
                    .foregroundColor(Color.deepPurple)
                
                // Buttons
                HStack(spacing: 16) {
                    if sessionManager.isTracking {
                        PauseButton {
                            sessionManager.pauseSession()
                        }
                    } else {
                        StartButton {
                            sessionManager.startSession(targetSteps: targetSteps, rewardMinutes: rewardMinutes)
                        }
                    }
                    SkipButton(action: onSkip)
                }
            }
            .padding(.horizontal, 10)
            .padding(.vertical, 16)
            .frame(maxWidth: .infinity)
            .background(
                RoundedRectangle(cornerRadius: 16)
                    .fill(Color.lightMint)
            )
            .overlay(
                RoundedRectangle(cornerRadius: 20)
                    .strokeBorder(
                        Color.lightPurple.opacity(0.5),
                        lineWidth: 2
                    )
            )
            
            
        }
        .padding(.horizontal, 24)
        .padding(.vertical, 28)
        .background(
            RoundedRectangle(cornerRadius: 24)
                .fill(Color(UIColor.systemBackground))
                .shadow(color: Color.black.opacity(0.08), radius: 16, x: 0, y: 8)
        )
    }
}

#Preview {
    ZStack {
        Color(white: 0.92).edgesIgnoringSafeArea(.all)
        
        StepUnlock()
            .padding(20)
            .environmentObject(SessionManager())
    }
}
