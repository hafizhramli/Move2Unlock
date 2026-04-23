import SwiftUI

struct DailyRoutine: View {
    
    // Configurable data
    var wakeUpTime: String = "05:00"
    var sleepStart: String = "22:00"
    var sleepEnd: String = "05:00"
    var workStart: String = "08:00"
    var workEnd: String = "17:00"
    
    var body: some View {
        VStack(alignment: .leading, spacing: 24) {
            // Header
            Text("Daily Routine")
                .font(.title2)
                .fontWeight(.bold)
                .foregroundColor(.white)
            
            // Wake Up Row
            RoutineRow(
                icon: "sun.max.fill",
                title: "Wake Up",
                subtitle: "Start Day",
                timeLabel: wakeUpTime
            )
            
            // Sleep Cycle Row
            RoutineRow(
                icon: "bed.double.fill",
                title: "Sleep Cycle",
                subtitle: "Rest Time",
                fromTime: sleepStart,
                toTime: sleepEnd
            )
            
            // Work Hours Row
            RoutineRow(
                icon: "desktopcomputer",
                title: "Work Hours",
                subtitle: "Activity Period",
                fromTime: workStart,
                toTime: workEnd
            )
        }
        .padding(.horizontal, 15)
        .padding(.vertical, 28)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            LinearGradient(
                gradient: Gradient(colors: [
                    Color(red: 85/255, green: 120/255, blue: 235/255),  // Blue
                    Color(red: 110/255, green: 80/255, blue: 230/255)   // Purple
                ]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        )
        .clipShape(RoundedRectangle(cornerRadius: 24))
        .shadow(color: Color(red: 100/255, green: 90/255, blue: 230/255).opacity(0.35), radius: 16, x: 0, y: 8)
    }
}

// MARK: - Routine Row Helper

private struct RoutineRow: View {
    var icon: String
    var title: String
    var subtitle: String
    var timeLabel: String? = nil   // Single time (e.g. Wake Up)
    var fromTime: String? = nil    // Range start
    var toTime: String? = nil      // Range end
    
    var body: some View {
        HStack(spacing: 16) {
            // Icon
            Image(systemName: icon)
                .font(.system(size: 28, weight: .medium))
                .foregroundColor(.white)
                .frame(width: 36)
            
            // Title + Subtitle
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.headline)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                Text(subtitle)
                    .font(.subheadline)
                    .fontWeight(.bold)
                    .foregroundColor(.white.opacity(0.75))
            }
            
            Spacer()
            
            // Time Display
            if let from = fromTime, let to = toTime {
                // Range: "22:00 until 05:00"
                HStack(spacing: 4) {
                    Text(from)
                        .font(.system(size: 16, weight: .bold).monospacedDigit())
                        .foregroundColor(.white)
                        .fixedSize()
                        .lineLimit(1)
                    Text("until")
                        .font(.caption.bold())
                        .foregroundColor(.white.opacity(0.85))
                        .fixedSize()
                    Text(to)
                        .font(.system(size: 16, weight: .bold).monospacedDigit())
                        .foregroundColor(.white)
                        .fixedSize()
                        .lineLimit(1)
                }
                .fixedSize()
            } else if let time = timeLabel {
                // Single time: "05:00"
                Text(time)
                    .font(.system(size: 16, weight: .bold).monospacedDigit())
                    .foregroundColor(.white)
                    .fixedSize()
                    .lineLimit(1)
            }
        }
    }
}

#Preview {
    ZStack {
        Color(white: 0.92).edgesIgnoringSafeArea(.all)
        
        DailyRoutine()
            .padding(20)
    }
}
