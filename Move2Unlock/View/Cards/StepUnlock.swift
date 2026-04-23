import SwiftUI

struct StepUnlock: View {
    var currentSteps: Int = 758
    var targetSteps: Int = 1000
    var rewardMinutes: Int = 15
    var onStart: () -> Void = {}
    var onSkip: () -> Void = {}
    
    // Remaining steps to reach the target
    var stepsRemaining: Int {
        max(0, targetSteps - currentSteps)
    }
    
    // Progress ratio for the bar
    var progress: Double {
        if targetSteps == 0 { return 0 }
        return Double(currentSteps) / Double(targetSteps)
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
                    .background(Color(red: 40/255, green: 27/255, blue: 164/255))
                    .clipShape(Circle())
            }
            
            // Step Count
            VStack(alignment: .leading, spacing: 4) {
                Text("\(currentSteps)")
                    .font(.system(size: 48, weight: .bold))
                    .foregroundColor(Color(red: 40/255, green: 27/255, blue: 164/255))
                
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
                    .foregroundColor(Color(red: 40/255, green: 27/255, blue: 164/255))
                
                // Buttons
                HStack(spacing: 16) {
                    StartButton(action: onStart)
                    SkipButton(action: onSkip)
                }
            }
            .padding(.horizontal, 10)
            .padding(.vertical, 16)
            .frame(maxWidth: .infinity)
            .background(
                RoundedRectangle(cornerRadius: 16)
                    .fill(Color(red: 200/255, green: 235/255, blue: 215/255))
            )
            .overlay(
                RoundedRectangle(cornerRadius: 20)
                    .strokeBorder(
                        Color(red: 140/255, green: 130/255, blue: 255/255).opacity(0.5),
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
    }
}
