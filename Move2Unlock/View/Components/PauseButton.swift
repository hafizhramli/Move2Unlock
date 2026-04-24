import SwiftUI

struct PauseButton: View {
    var action: () -> Void = {}
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 4) {
                Image(systemName: "pause.fill")
                    .font(.system(size: 12, weight: .bold))
                Text("Pause")
                    .font(.system(size: 14, weight: .bold))
            }
            .foregroundColor(.white)
            .frame(width: 80, height: 34)
            .background(Color.red)
            .clipShape(Capsule())
        }
    }
}

#Preview {
    PauseButton()
}
