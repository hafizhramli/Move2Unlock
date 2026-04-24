import SwiftUI
import CoreMotion
internal import Combine

class PedometerManager: ObservableObject {
    private let pedometer = CMPedometer()
    
    @Published var currentSteps: Int = 0
    @Published var isTracking: Bool = false
    
    func startTracking() {
        guard CMPedometer.isStepCountingAvailable() else {
            print("Pedometer is not available on this device.")
            return
        }
        
        isTracking = true
        currentSteps = 0
        
        pedometer.startUpdates(from: Date()) { [weak self] pedometerData, error in
            guard let self = self, let pedometerData = pedometerData, error == nil else {
                print("Error tracking steps: \(error?.localizedDescription ?? "Unknown error")")
                return
            }
            
            DispatchQueue.main.async {
                self.currentSteps = pedometerData.numberOfSteps.intValue
            }
        }
    }
    
    func pauseTracking() {
        pedometer.stopUpdates()
        isTracking = false
    }
}
