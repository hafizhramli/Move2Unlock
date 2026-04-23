//
//  StepperTimeView.swift
//  Move2Unlock
//
//  Created by Hafizh Ramli on 17/04/26.
//
import SwiftUI

struct StepperTimeView: View {
    @Binding var selectedDate: Date

    var body: some View {
        DatePicker("Select Time", selection: $selectedDate, displayedComponents: .hourAndMinute)
            .datePickerStyle(.wheel)
            .labelsHidden()
    }

}

#Preview {
    StepperTimeView(selectedDate: .constant(Date()))
}
