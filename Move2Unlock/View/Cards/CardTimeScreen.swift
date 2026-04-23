import SwiftUI

struct CardTimeScreen: View {
    var usedMinutes: Int
    var totalMinutes: Int
    
    // Calculate remaining time safely
    var remainingMinutes: Int {
        max(0, totalMinutes - usedMinutes)
    }
    
    // Calculates the progress ratio for the donut chart (progress mapping to remaining time)
    var progress: Double {
        if totalMinutes == 0 { return 0 }
        return Double(remainingMinutes) / Double(totalMinutes)
    }
    
    // Calculates the percentage of time that has been used
    var percentageUsed: Int {
        if totalMinutes == 0 { return 0 }
        return Int((Double(usedMinutes) / Double(totalMinutes)) * 100)
    }
    
    // Helper function to format minutes into "Xh Ym"
    func formatTime(_ minutes: Int) -> String {
        let h = minutes / 60
        let m = minutes % 60
        return "\(h)h \(m)m"
    }

    var body: some View {
        VStack(spacing: 24) {
            // Header Section
            HStack {
                Text("Time Screen")
                    .font(.title2)
                    .fontWeight(.bold)
                Spacer()
                Image(systemName: "figure.walk")
                    .font(.system(size: 16, weight: .bold))
                    .foregroundColor(.white)
                    .padding(8)
                    .background(Color(red: 40/255, green: 27/255, blue: 164/255)) // Dark blue background
                    .clipShape(Circle())
            }
            
            // Central Donut Diagram
            ZStack {
                DiagramDonat(progress: progress, lineWidth: 36)
                    .frame(width: 220, height: 220)
                
                VStack(spacing: 4) {
                    Text(formatTime(remainingMinutes))
                        .font(.system(size: 38, weight: .bold))
                        .foregroundColor(.primary)
                    
                    Text("remaining")
                        .font(.headline)
                        .fontWeight(.semibold)
                        .foregroundColor(.gray)
                }
            }
            .padding(.vertical, 10)
            
            // Footer Details Section
            VStack(spacing: 6) {
                Text("Used: \(formatTime(usedMinutes)) of \(formatTime(totalMinutes))")
                    .font(.headline)
                    .fontWeight(.bold)
                    .foregroundColor(.primary)
                
                Text("\(percentageUsed)% of daily quota")
                    .font(.subheadline)
                    .fontWeight(.bold)
                    .foregroundColor(.gray)
            }
        }
        .padding(.horizontal, 24)
        .padding(.vertical, 30)
        .background(
            RoundedRectangle(cornerRadius: 24)
                .fill(Color(UIColor.systemBackground))
                // Smooth shadow for the glass/card effect
                .shadow(color: Color.black.opacity(0.08), radius: 16, x: 0, y: 8)
        )
    }
}

#Preview {
    ZStack {
        // A light grey background to showcase the card shadow
        Color(white: 0.92).edgesIgnoringSafeArea(.all)
        
        VStack(spacing: 40) {
            // Case 1: 35 minutes used of 2 hours total (matches your image)
            CardTimeScreen(usedMinutes: 35, totalMinutes: 120)
                .padding()
            
            // Case 2: Demonstrating reusability with a different quota
            CardTimeScreen(usedMinutes: 150, totalMinutes: 180)
                .padding()
        }
    }
}
