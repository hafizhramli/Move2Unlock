import SwiftUI
import FamilyControls
import ManagedSettings

struct LockApp: View {
    @EnvironmentObject var familyControlsManager: FamilyControlsManager
    
    // Up to 3 restricted apps to preview
    private var previewApps: [ApplicationToken] {
        Array(familyControlsManager.enabledApps.prefix(3))
    }
    
    var body: some View {
        ZStack {
            VStack(alignment: .leading, spacing: 16) {
                Text("Lock Screen")
                    .font(.title2)
                    .fontWeight(.bold)
                
                HStack(spacing: 8) {
                    // Show restricted app icons
                    ForEach(previewApps, id: \.self) { token in
                        VStack(alignment: .center, spacing: 4) {
                            ZStack {
                                GlassCardView()
                                Label(token)
                                    .labelStyle(.iconOnly)
                                    .frame(width: 30, height: 30)
                                    .clipShape(RoundedRectangle(cornerRadius: 7))
                            }
                            Label(token)
                                .labelStyle(.titleOnly)
                                .font(.caption2)
                                .foregroundColor(.primary)
                                .lineLimit(1)
                        }
                        .frame(width: 60)
                    }
                    
                    // Add App navigation button
                    NavigationLink(destination: PushNavigation()) {
                        VStack(alignment: .center, spacing: 4) {
                            AddApp()
                            Text("Add App")
                                .font(.caption2)
                                .foregroundColor(.primary)
                        }
                        .frame(width: 60)
                    }
                    .buttonStyle(PlainButtonStyle())
                    
                    Spacer()
                }
            }
            .padding(.horizontal, 20)
        }
        .frame(width: 365, height: 145)
        .background(.ultraThinMaterial)
        .cornerRadius(20)
        .shadow(color: Color.black.opacity(0.04), radius: 10, x: 0, y: 4)
        .shadow(color: Color.black.opacity(0.1), radius: 10, x: 0, y: 10)
    }
}

#Preview {
    NavigationStack {
        LockApp()
            .environmentObject(FamilyControlsManager.shared)
    }
}
