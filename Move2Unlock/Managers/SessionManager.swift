import SwiftUI
import CoreMotion
internal import Combine

class SessionManager: ObservableObject {
    private let pedometer = CMPedometer()
    
    // Step Tracking State
    @Published var currentSteps: Int = 0
    @Published var isTracking: Bool = false
    
    // Session Settings
    @Published var targetSteps: Int = 1000
    @Published var rewardMinutes: Int = 15
    
    // Timer State
    @Published var isUnlocked: Bool = false
    @Published var remainingRewardSeconds: Int = 0
    
    // Effective session duration (may be capped by daily limit)
    private(set) var effectiveSessionMinutes: Int = 0
    
    private var timer: Timer?
    
    // MARK: - Step Tracking

    func startSession(targetSteps: Int, rewardMinutes: Int) {
        let familyControls = FamilyControlsManager.shared
        
        // Check daily limit before even starting
        guard !familyControls.isDailyLimitReached else {
            print("Daily screen time limit reached. Cannot start a new session.")
            return
        }
        
        self.targetSteps = targetSteps
        self.rewardMinutes = rewardMinutes
        
        guard CMPedometer.isStepCountingAvailable() else {
            print("Pedometer is not available on this device.")
            return
        }
        
        isTracking = true
        isUnlocked = false
        currentSteps = 0
        timer?.invalidate()
        
        pedometer.startUpdates(from: Date()) { [weak self] pedometerData, error in
            guard let self = self, let pedometerData = pedometerData, error == nil else {
                print("Error tracking steps: \(error?.localizedDescription ?? "Unknown error")")
                return
            }
            
            DispatchQueue.main.async {
                self.currentSteps = pedometerData.numberOfSteps.intValue
                self.checkUnlockCondition()
            }
        }
    }
    
    func pauseSession() {
        pedometer.stopUpdates()
        isTracking = false
        timer?.invalidate()
    }
    
    private func checkUnlockCondition() {
        if !isUnlocked && currentSteps >= targetSteps {
            unlockSession()
        }
    }
    
    // MARK: - Timer Logic

    private func unlockSession() {
        let familyControls = FamilyControlsManager.shared
        
        // Cap the reward by the remaining daily allowance
        effectiveSessionMinutes = familyControls.effectiveSessionMinutes(requested: rewardMinutes)
        
        guard effectiveSessionMinutes > 0 else {
            print("No daily minutes remaining. Session not unlocked.")
            isTracking = false
            return
        }
        
        isUnlocked = true
        pedometer.stopUpdates()
        
        // Initialize countdown from the effective (possibly capped) session duration
        remainingRewardSeconds = effectiveSessionMinutes * 60
        
        // Grant app access — lifts Screen Time shield
        familyControls.grantAccess()
        
        timer?.invalidate()
        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { [weak self] _ in
            self?.updateTimer()
        }
    }
    
    private func updateTimer() {
        guard isUnlocked else { return }
        
        if remainingRewardSeconds > 0 {
            remainingRewardSeconds -= 1
        } else {
            // Timer finished — revoke app access
            timer?.invalidate()
            isTracking = false
            isUnlocked = false
            
            // Re-apply Screen Time shield and record daily usage
            FamilyControlsManager.shared.revokeAccess(sessionMinutes: effectiveSessionMinutes)
        }
    }
    
    deinit {
        timer?.invalidate()
    }
}
