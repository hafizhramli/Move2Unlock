import SwiftUI

struct TimeCountModal: View {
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
                
                Text("Edit Time")
                    .font(.system(size: 20, weight: .semibold))
                
                Spacer()
                
                ButtonSubmitView {
                    value = tempValue
                    print("Time Count Disubmit: \(value)")
                    dismiss()
                }
            }
            .padding(.horizontal, 20)
            
            Spacer()
            
            // Komponen Stepper untuk memilih waktu
            StepperTimeView(selectedDate: Binding(
                get: {
                    var components = DateComponents()
                    components.hour = tempValue
                    components.minute = 0
                    return Calendar.current.date(from: components) ?? Date()
                },
                set: { newDate in
                    let hour = Calendar.current.component(.hour, from: newDate)
                    tempValue = hour
                }
            ))
            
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
            TimeCountModal(value: .constant(22))
                .frame(height: 400)
                .clipShape(RoundedRectangle(cornerRadius: 30))
                .padding(.horizontal, 10),
            alignment: .bottom
        )
}
