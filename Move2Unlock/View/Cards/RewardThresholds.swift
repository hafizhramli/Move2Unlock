import SwiftUI

struct RewardThresholds: View {
    @State private var stepsRequired: Int = 1000
    @State private var timeRewardMinutes: Int = 15
    @State private var showStepModal: Bool = false
    @State private var showTimeModal: Bool = false

    var body: some View {
        VStack(alignment: .leading, spacing: 24) {
            // Header
            HStack {
                Text("Reward Thresholds")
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

            // Steps Required Row
            Button {
                showStepModal = true
            } label: {
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Steps Required")
                            .font(.headline)
                            .fontWeight(.bold)
                            .foregroundColor(.primary)
                        Text("Steps needed per reward")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                            .lineLimit(1)
                            .minimumScaleFactor(0.7)
                    }
                    Spacer()
                    Text("\(stepsRequired)")
                        .font(.headline)
                        .fontWeight(.bold)
                        .foregroundColor(.primary)
                    Image(systemName: "chevron.right")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(.secondary)
                }
            }

            // Divider
//            Divider()

            // Time Rewards Row
            Button {
                showTimeModal = true
            } label: {
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Time Rewards")
                            .font(.headline)
                            .fontWeight(.bold)
                            .foregroundColor(.primary)
                        Text("Minutes earned per milestone")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                            .lineLimit(1)
                            .minimumScaleFactor(0.7)
                    }
                    Spacer()
                    Text("\(timeRewardMinutes) min")
                        .font(.headline)
                        .fontWeight(.bold)
                        .foregroundColor(.primary)
                    Image(systemName: "chevron.right")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(.secondary)
                }
            }

            // Summary Banner
            HStack {
                Spacer()
                Text("Current: Every \(stepsRequired) steps = \(timeRewardMinutes) minutes")
                    .font(.subheadline .bold())
                    .foregroundColor(.primary)
                Spacer()
            }
            .padding(.vertical, 16)
            .background(
                RoundedRectangle(cornerRadius: 16)
                    .fill(Color(red: 200/255, green: 235/255, blue: 215/255))
            )
        }
        .padding(.horizontal, 24)
        .padding(.vertical, 24)
        .background(
            RoundedRectangle(cornerRadius: 24)
                .fill(Color(UIColor.systemBackground))
                .shadow(color: Color.black.opacity(0.08), radius: 16, x: 0, y: 8)
        )
        // Steps Required modal
        .sheet(isPresented: $showStepModal) {
            StepCountModal(value: $stepsRequired)
                .presentationDetents([.fraction(0.45)])
                .presentationDragIndicator(.hidden)
        }
        // Time Rewards modal
        .sheet(isPresented: $showTimeModal) {
            TimeRewards(value: $timeRewardMinutes)
                .presentationDetents([.fraction(0.45)])
                .presentationDragIndicator(.hidden)
        }
    }
}

#Preview {
    ZStack {
        Color(white: 0.92).edgesIgnoringSafeArea(.all)

        RewardThresholds()
            .padding(20)
    }
}
