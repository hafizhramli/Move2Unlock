import SwiftUI
internal import Combine

struct ResetTime: View {
    @State private var timeRemaining = "00 : 00 : 00"
    
    // Timer that fires every second
    let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()
    
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            // Header
            HStack(spacing: 8) {
                Image(systemName: "clock")
                    .font(.system(size: 22, weight: .bold))
                Text("Time Until Reset")
                    .font(.title2)
                    .fontWeight(.bold)
            }
            .foregroundColor(.white)
            
            // Main Countdown Value
            Text(timeRemaining)
                // Monospaced digit ensures that the width of the characters doesn't jump around
                .font(.system(size: 48, weight: .bold, design: .rounded).monospacedDigit())
                .foregroundColor(.white)
                .padding(.vertical, 8)
            
            // Footer Description
            Text("Time will reset at 00:00 every day")
                .font(.headline)
                .fontWeight(.medium)
                .foregroundColor(.white.opacity(0.85))
        }
        .padding(.horizontal, 28)
        .padding(.vertical, 32)
        .frame(maxWidth: .infinity, alignment: .leading)
        // Background Gradient
        .background(
            LinearGradient(
                gradient: Gradient(colors: [
                    Color(red: 85/255, green: 153/255, blue: 236/255), // Light vibrant blue
                    Color(red: 104/255, green: 82/255, blue: 250/255)  // Purple/Indigo
                ]),
                startPoint: .leading,
                endPoint: .trailing
            )
        )
        .cornerRadius(24)
        .shadow(color: Color(red: 104/255, green: 82/255, blue: 250/255).opacity(0.3), radius: 15, x: 0, y: 8)
        
        // Timer Logic Binding
        .onAppear(perform: updateTimer)
        .onReceive(timer) { _ in
            updateTimer()
        }
    }
    
    // Core function to update countdown
    private func updateTimer() {
        var calendar = Calendar.current
        
        // Define exact timezone constraint (Western Indonesian Time)
        if let wib = TimeZone(identifier: "Asia/Jakarta") {
            calendar.timeZone = wib
        }
        
        let now = Date()
        let startOfToday = calendar.startOfDay(for: now)
        
        // Locate exactly 00:00 WIB of tomorrow
        guard let nextMidnight = calendar.date(byAdding: .day, value: 1, to: startOfToday) else {
            return
        }
        
        let remainder = nextMidnight.timeIntervalSince(now)
        
        if remainder <= 0 {
            timeRemaining = "00 : 00 : 00"
            return
        }
        
        let hours = Int(remainder) / 3600
        let minutes = (Int(remainder) % 3600) / 60
        let seconds = Int(remainder) % 60
        
        timeRemaining = String(format: "%02d : %02d : %02d", hours, minutes, seconds)
    }
}

#Preview {
    ZStack {
        // App background preview wrapper 
        Color(white: 0.92).edgesIgnoringSafeArea(.all)
        
        ResetTime()
            .padding(20)
    }
}
