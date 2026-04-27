import SwiftUI

struct DiagramDonat: View {
    var progress: Double
    var lineWidth: CGFloat = 20
    var trackColor: Color = .deepPurple
    var progressColor: Color = .skyBlue
    
    var body: some View {
        ZStack {
            // Background track
            Circle()
                .stroke(trackColor, lineWidth: lineWidth)
            
            // Progress
            Circle()
                .trim(from: 0.0, to: CGFloat(min(max(progress, 0.0), 1.0)))
                .stroke(progressColor, style: StrokeStyle(lineWidth: lineWidth, lineCap: .round))
                .rotationEffect(Angle(degrees: -90))
                .animation(.easeInOut(duration: 0.5), value: progress)
        }
        .padding(lineWidth / 2) // Padding so the round caps don't get clipped
    }
}

#Preview {
    VStack(spacing: 50) {
        DiagramDonat(progress: 0.8, lineWidth: 30)
            .frame(width: 250, height: 250)
        
//        DiagramDonat(progress: 0.35, lineWidth: 15)
//            .frame(width: 120, height: 120)
    }
}
