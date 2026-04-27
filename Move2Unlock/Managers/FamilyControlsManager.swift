import Foundation
import FamilyControls
import ManagedSettings
internal import Combine

class FamilyControlsManager: ObservableObject {
    static let shared = FamilyControlsManager()
    private let store = ManagedSettingsStore()
    
    // MARK: - App Selection
    
    /// All apps the user has picked from the FamilyActivityPicker
    @Published var selection = FamilyActivitySelection()
    
    /// Apps currently restricted via Screen Time (toggled ON in PushNavigation)
    @Published var enabledApps: Set<ApplicationToken> = []
    
    @Published var isAuthorized = false
    
    // MARK: - Daily Limit Tracking
    
    /// Maximum daily app access across all sessions (2 hours)
    let dailyLimitMinutes: Int = 120
    
    /// Total minutes of access granted today
    @Published var dailyMinutesGranted: Int = 0
    
    /// How many minutes remain in today's allowance
    var remainingDailyMinutes: Int {
        max(0, dailyLimitMinutes - dailyMinutesGranted)
    }
    
    /// Whether the 2-hour daily cap has been reached
    var isDailyLimitReached: Bool {
        dailyMinutesGranted >= dailyLimitMinutes
    }
    
    // UserDefaults keys
    private let kDailyMinutesKey = "familyControls_dailyMinutesGranted"
    private let kDailyDateKey    = "familyControls_dailyDate"
    
    // MARK: - Init
    
    private init() {
        loadDailyUsage()
    }
    
    // MARK: - Authorization
    
    func requestAuthorization() {
        Task {
            do {
                try await AuthorizationCenter.shared.requestAuthorization(for: .individual)
                DispatchQueue.main.async {
                    self.isAuthorized = true
                    print("Family Controls authorization granted.")
                }
            } catch {
                DispatchQueue.main.async {
                    self.isAuthorized = false
                    print("Failed to authorize Family Controls: \(error.localizedDescription)")
                }
            }
        }
    }
    
    // MARK: - Restriction Control (Toggle per-app in PushNavigation)
    
    func isAppRestricted(_ token: ApplicationToken) -> Bool {
        enabledApps.contains(token)
    }
    
    func setAppRestricted(_ token: ApplicationToken, restricted: Bool) {
        if restricted {
            enabledApps.insert(token)
        } else {
            enabledApps.remove(token)
        }
        // Only apply the full shield if no session is currently active
        if !isAccessGranted {
            applyShield()
        }
    }
    
    // MARK: - Session Access Control
    
    /// Whether apps are currently accessible (shield temporarily lifted)
    @Published var isAccessGranted: Bool = false
    
    /// Returns the effective session minutes capped by remaining daily allowance
    func effectiveSessionMinutes(requested: Int) -> Int {
        min(requested, remainingDailyMinutes)
    }
    
    /// Lifts the shield so selected apps are accessible for the session
    func grantAccess() {
        guard !isDailyLimitReached else {
            print("Daily limit of \(dailyLimitMinutes) minutes reached. No access granted.")
            return
        }
        isAccessGranted = true
        store.shield.applications = nil  // Remove shield → apps are accessible
    }
    
    /// Re-applies the shield and records the session's minutes against the daily limit
    func revokeAccess(sessionMinutes: Int) {
        isAccessGranted = false
        applyShield()
        // Record usage
        dailyMinutesGranted = min(dailyLimitMinutes, dailyMinutesGranted + sessionMinutes)
        saveDailyUsage()
        print("Session ended. Daily usage: \(dailyMinutesGranted)/\(dailyLimitMinutes) minutes.")
    }
    
    /// Remove all restrictions (e.g., when the user removes all apps)
    func removeAllRestrictions() {
        enabledApps.removeAll()
        store.shield.applications = nil
    }
    
    // MARK: - Private Helpers
    
    private func applyShield() {
        store.shield.applications = enabledApps.isEmpty ? nil : enabledApps
    }
    
    // MARK: - Daily Usage Persistence
    
    private func loadDailyUsage() {
        let defaults = UserDefaults.standard
        let storedDate = defaults.string(forKey: kDailyDateKey) ?? ""
        let today = todayDateString()
        
        if storedDate == today {
            dailyMinutesGranted = defaults.integer(forKey: kDailyMinutesKey)
        } else {
            // New day — reset counter
            dailyMinutesGranted = 0
            saveDailyUsage()
        }
    }
    
    private func saveDailyUsage() {
        let defaults = UserDefaults.standard
        defaults.set(dailyMinutesGranted, forKey: kDailyMinutesKey)
        defaults.set(todayDateString(), forKey: kDailyDateKey)
    }
    
    private func todayDateString() -> String {
        let fmt = DateFormatter()
        fmt.dateFormat = "yyyy-MM-dd"
        return fmt.string(from: Date())
    }
}
