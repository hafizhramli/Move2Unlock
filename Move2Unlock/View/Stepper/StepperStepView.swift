import SwiftUI

struct StepperStepView: View {
    @Binding var selectedValue: Int
    var range: ClosedRange<Int>
    var unitLabel: String
    
    var body: some View {
        ZStack {
            Picker(unitLabel, selection: $selectedValue) {
                ForEach(range, id: \.self) { value in
                    Text("\(value)")
                        .font(.system(size: 24, weight: .regular))
                        .tag(value)
                }
            }
            .pickerStyle(.wheel)
            .frame(width: 293)
            
            Text(unitLabel)
                .font(.system(size: 24, weight: .regular))
                .offset(x: 60) 
        }
        .frame(height: 150)
    }
}

#Preview {
    VStack(spacing: 20) {
        StepperStepView(selectedValue: .constant(100), range: 1...1000, unitLabel: "Step")
        StepperStepView(selectedValue: .constant(15), range: 1...60, unitLabel: "Min")
        StepperStepView(selectedValue: .constant(2), range: 1...24, unitLabel: "Hour")
    }
}
