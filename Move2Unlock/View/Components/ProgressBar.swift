import SwiftUI

struct ProgressBar: View {
    var progress: Double // Range 0.0 to 1.0
    var trackColor: Color = Color(red: 218/255, green: 226/255, blue: 255/255) // Light blue/purple track
    var progressColor: Color = Color(red: 58/255, green: 100/255, blue: 250/255) // Vibrant blue
    var progressBorderColor: Color = Color(red: 100/255, green: 95/255, blue: 255/255) // Outer border of progress
    var height: CGFloat = 20
    
    var body: some View {
        GeometryReader { geometry in
            ZStack(alignment: .leading) {
                // Background Track
                Capsule()
                    .fill(trackColor)
                    .frame(width: geometry.size.width, height: height)
                
                // Active Progress
                // Using max(height, width) so the capsule doesn't squish when progress is very close to 0
                let progressWidth = max(height, geometry.size.width * CGFloat(min(max(progress, 0.0), 1.0)))
                
                Capsule()
                    .fill(progressColor)
                    .overlay(
                        Capsule()
                            .strokeBorder(progressBorderColor, lineWidth: 2)
                    )
                    .frame(width: progressWidth, height: height)
                    .animation(.easeInOut(duration: 0.5), value: progress)
            }
        }
        .frame(height: height) // Ensures the height of the view matches our capsule
    }
}

#Preview {
    VStack(spacing: 30) {
        ProgressBar(progress: 0.6)
            .padding(.horizontal)
            
        ProgressBar(progress: 0.25, height: 12)
            .padding(.horizontal)
            
        ProgressBar(progress: 0.9, height: 30)
            .padding(.horizontal)
    }
}
