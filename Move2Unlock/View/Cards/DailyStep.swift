import SwiftUI

struct DailyStep: View {
    var steps: Int = 758
    
    var body: some View {
        HStack(spacing: 0) {
            // Left: Text content
            VStack(alignment: .leading, spacing: 10) {
                Text("Daily Step")
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundColor(.primary)
                
                Text("\(steps)")
                    .font(.system(size: 52, weight: .bold))
                    .foregroundColor(Color(red: 58/255, green: 80/255, blue: 235/255))
                
                Text("Step today")
                    .font(.headline)
                    .foregroundColor(.secondary)
            }
            .padding(.leading, 24)
            .padding(.vertical, 28)
            
            Spacer()
            
            // Right: Running woman image
            Image("runwoman")
                .resizable()
                .scaledToFill()
                .frame(width: 160, height: 180)
                .clipped()
                .blur(radius: 2)
        }
        .frame(maxWidth: .infinity)
        .background(
            RoundedRectangle(cornerRadius: 24)
                .fill(Color(red: 178/255, green: 228/255, blue: 210/255)) // Mint green
                .shadow(color: Color.black.opacity(0.08), radius: 16, x: 0, y: 8)
        )
        .clipShape(RoundedRectangle(cornerRadius: 24))
    }
}

#Preview {
    ZStack {
        Color(white: 0.92).edgesIgnoringSafeArea(.all)
        
        DailyStep()
            .padding(20)
    }
}
