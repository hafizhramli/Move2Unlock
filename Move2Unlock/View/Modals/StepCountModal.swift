import SwiftUI

struct StepCountModal: View {
    @Environment(\.dismiss) var dismiss
    @Binding var value: Int
    @State private var tempValue: Int = 0
    
    var body: some View {
        VStack(spacing: 0) {
            // Drag Indicator (Opsional jika menggunakan custom sheet)
            Capsule()
                .fill(Color(.systemGray4))
                .frame(width: 40, height: 5)
                .padding(.top, 12)
                .padding(.bottom, 20)
            
            // Top Bar (Cancel, Title, Submit)
            HStack {
                ButtonCancelView {
                    dismiss()
                }
                
                Spacer()
                
                Text("Edit Step Count")
                    .font(.system(size: 20, weight: .semibold))
                
                Spacer()
                
                ButtonSubmitView {
                    value = tempValue
                    print("Step Count Disubmit: \(value)")
                    dismiss()
                }
            }
            .padding(.horizontal, 20)
            
            Spacer()
            
            // Komponen Stepper untuk memilih angka
            StepperStepView(
                selectedValue: $tempValue,
                range: 1...10000, // Range bisa disesuaikan
                unitLabel: "Step"
            )
            
            Spacer()
            Spacer()
            // Menambah sedikit kelegaan di bagian bawah
        }
        .background(Color(.systemBackground))
        .onAppear {
            tempValue = value
        }
        // Apabila ditaruh di custom modifier, bisa menggunakan corner radius
    }
}

#Preview {
    Color.black.opacity(0.3)
        .ignoresSafeArea()
        // Contoh melihat modal jika dirender setengah layar
        .overlay(
            StepCountModal(value: .constant(1000))
                .frame(height: 400)
                .clipShape(RoundedRectangle(cornerRadius: 30))
                .padding(.horizontal, 10),
            alignment: .bottom
        )
}
