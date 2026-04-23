import SwiftUI

struct ScheduleManagement: View {
    @State private var startSleepHour: Int = 5
    @State private var wakeUpHour: Int = 5
    @State private var workStartHour: Int = 8
    @State private var workEndHour: Int = 17
    
    @State private var showStartSleepModal: Bool = false
    @State private var showWakeUpModal: Bool = false
    @State private var showWorkStartModal: Bool = false
    @State private var showWorkEndModal: Bool = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: 24) {
            // Header
            Text("Schedule Management")
                .font(.title2)
                .fontWeight(.bold)
                .foregroundColor(.white)
            
            // Start Sleep Row
            Button {
                showStartSleepModal = true
            } label: {
                ScheduleRow(title: "Start Sleep", subtitle: "Daily wake up schedule", hour: startSleepHour)
            }
            
            // Wake Up Time Row
            Button {
                showWakeUpModal = true
            } label: {
                ScheduleRow(title: "Wake Up Time", subtitle: "Daily wake up schedule", hour: wakeUpHour)
            }
            
            // Work Start Row
            Button {
                showWorkStartModal = true
            } label: {
                ScheduleRow(title: "Work Start", subtitle: "Beginning of work hours", hour: workStartHour)
            }
            
            // Work End Row
            Button {
                showWorkEndModal = true
            } label: {
                ScheduleRow(title: "Work End", subtitle: "End of Work Hours", hour: workEndHour)
            }
        }
        .padding(.horizontal, 24)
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
        
        // Modals
        .sheet(isPresented: $showStartSleepModal) {
            TimeCountModal(value: $startSleepHour)
                .presentationDetents([.fraction(0.45)])
                .presentationDragIndicator(.hidden)
        }
        .sheet(isPresented: $showWakeUpModal) {
            TimeCountModal(value: $wakeUpHour)
                .presentationDetents([.fraction(0.45)])
                .presentationDragIndicator(.hidden)
        }
        .sheet(isPresented: $showWorkStartModal) {
            TimeCountModal(value: $workStartHour)
                .presentationDetents([.fraction(0.45)])
                .presentationDragIndicator(.hidden)
        }
        .sheet(isPresented: $showWorkEndModal) {
            TimeCountModal(value: $workEndHour)
                .presentationDetents([.fraction(0.45)])
                .presentationDragIndicator(.hidden)
        }
    }
}

private struct ScheduleRow: View {
    var title: String
    var subtitle: String
    var hour: Int
    
    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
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
            Text(String(format: "%02d:00", hour))
                .font(.title2.bold().monospacedDigit())
                .foregroundColor(.white)
            Image(systemName: "chevron.right")
                .font(.system(size: 16, weight: .bold))
                .foregroundColor(.white)
        }
    }
}

#Preview {
    ZStack {
        Color(white: 0.92).edgesIgnoringSafeArea(.all)
        
        ScheduleManagement()
            .padding(20)
    }
}
