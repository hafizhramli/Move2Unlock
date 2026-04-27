import SwiftUI
import FamilyControls
import ManagedSettings

struct PushNavigation: View {
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var familyControlsManager: FamilyControlsManager
    
    @State private var isPickerPresented = false
    
    // All apps that have been picked from the system picker
    private var pickedApps: [ApplicationToken] {
        Array(familyControlsManager.selection.applicationTokens)
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            
            // Back Button
            HStack {
                BackButton {
                    dismiss()
                }
                Spacer()
            }
            .padding(.horizontal, 20)
            .padding(.top, 10)
            
            // Page Title
            Text("App List")
                .font(.largeTitle)
                .bold()
                .padding(.horizontal, 20)
                .padding(.top, 20)
                .padding(.bottom, 8)
            
            Text("Toggle to restrict apps via Screen Time.")
                .font(.subheadline)
                .foregroundColor(.secondary)
                .padding(.horizontal, 20)
                .padding(.bottom, 24)
            
            // App List
            ScrollView(showsIndicators: false) {
                VStack(spacing: 0) {
                    if pickedApps.isEmpty {
                        // Empty state
                        VStack(spacing: 12) {
                            Image(systemName: "iphone.slash")
                                .font(.system(size: 44))
                                .foregroundColor(.gray)
                            Text("No apps added yet")
                                .font(.headline)
                                .foregroundColor(.secondary)
                            Text("Tap \"Add Apps\" to choose which apps to restrict.")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                                .multilineTextAlignment(.center)
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.top, 60)
                    } else {
                        ForEach(pickedApps, id: \.self) { token in
                            AppToggleRow(
                                token: token,
                                isRestricted: familyControlsManager.isAppRestricted(token)
                            ) { restricted in
                                familyControlsManager.setAppRestricted(token, restricted: restricted)
                            }
                            
                            Divider()
                                .padding(.leading, 76)
                        }
                    }
                }
                .background(Color(UIColor.systemBackground))
                .cornerRadius(16)
                .padding(.horizontal, 20)
            }
            
            Spacer()
            
            // Add Apps Button
            Button {
                isPickerPresented = true
            } label: {
                Label("Add Apps", systemImage: "plus.circle.fill")
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.vibrantBlue)
                    .foregroundColor(.white)
                    .cornerRadius(16)
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 24)
        }
        .background(Color(.systemGray6).ignoresSafeArea())
        .navigationBarHidden(true)
        .familyActivityPicker(
            isPresented: $isPickerPresented,
            selection: $familyControlsManager.selection
        )
    }
}

// MARK: - App Toggle Row

struct AppToggleRow: View {
    let token: ApplicationToken
    let isRestricted: Bool
    let onToggle: (Bool) -> Void
    
    var body: some View {
        HStack(spacing: 16) {
            // App icon from FamilyControls token
            Label(token)
                .labelStyle(.iconOnly)
                .frame(width: 44, height: 44)
                .clipShape(RoundedRectangle(cornerRadius: 10))
            
            // App name from token label
            Label(token)
                .labelStyle(.titleOnly)
                .font(.system(size: 17, weight: .medium))
            
            Spacer()
            
            Toggle("", isOn: Binding(
                get: { isRestricted },
                set: { onToggle($0) }
            ))
            .labelsHidden()
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
    }
}

#Preview {
    NavigationStack {
        PushNavigation()
            .environmentObject(FamilyControlsManager.shared)
    }
}
