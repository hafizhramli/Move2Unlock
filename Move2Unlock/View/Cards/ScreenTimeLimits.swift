import SwiftUI

struct ScreenTimeLimits: View {
    @State private var dailyLimitMinutes: Int = 120
    @State private var showModal: Bool = false

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            // Header
            HStack {
                Text("Screen Time Limits")
                    .font(.title2)
                    .fontWeight(.bold)
                Spacer()
                Image(systemName: "clock")
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundColor(Color(red: 80/255, green: 70/255, blue: 200/255))
//                    .padding(8)
                    .background(
                        Circle()
                            .strokeBorder(Color(red: 80/255, green: 70/255, blue: 200/255), lineWidth: 1.5)
                    )
            }

            // Daily Limit Row
            Button {
                showModal = true
            } label: {
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Daily Limit")
                            .font(.headline)
                            .fontWeight(.bold)
                            .foregroundColor(.primary)
                        Text("Maximum social media time per day")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                            .lineLimit(1)
                            .minimumScaleFactor(0.6)
                    }

                    Spacer()

                    Text("\(dailyLimitMinutes) min")
                        .font(.headline)
                        .fontWeight(.bold)
                        .foregroundColor(.primary)

                    Image(systemName: "chevron.right")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(.secondary)
                }
            }
        }
        .padding(.horizontal, 24)
        .padding(.vertical, 24)
        .background(
            RoundedRectangle(cornerRadius: 24)
                .fill(Color(UIColor.systemBackground))
                .shadow(color: Color.black.opacity(0.08), radius: 16, x: 0, y: 8)
        )
        .sheet(isPresented: $showModal) {
            ScreenCountModal(value: $dailyLimitMinutes)
                .presentationDetents([.fraction(0.45)])
                .presentationDragIndicator(.hidden)
        }
    }
}

#Preview {
    ZStack {
        Color(white: 0.92).edgesIgnoringSafeArea(.all)

        ScreenTimeLimits()
            .padding(20)
    }
}
