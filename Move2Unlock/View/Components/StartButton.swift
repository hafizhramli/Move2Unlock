import SwiftUI

struct StartButton: View {
    var action: () -> Void = {}
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 4) {
                Image(systemName: "play.fill")
                    .font(.system(size: 12, weight: .bold))
                Text("Start")
                    .font(.system(size: 14, weight: .bold))
            }
            .foregroundColor(.white)
            .frame(width: 80, height: 34)
            .background(Color.blue)
            .clipShape(Capsule())
        }
    }
}

#Preview {
    StartButton()
}
