import SwiftUI

struct ButtonSubmitView: View {
    var action: () -> Void = {}
    
    var body: some View {
        Button(action: action) {
            Image(systemName: "arrow.up")
                .font(.system(size: 20, weight: .medium))
                .foregroundColor(.white)
                .frame(width: 44, height: 44)
                .background(Color.blue)
                .clipShape(Circle())
                // Optional shadow if you want to match common Apple styling
                // .shadow(color: Color.black.opacity(0.15), radius: 5, x: 0, y: 3)
        }
    }
}

#Preview {
    ButtonSubmitView()
}
