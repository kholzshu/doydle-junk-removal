import SwiftUI

struct BookingScheduleStep: View {
    @Bindable var viewModel: BookingViewModel

    private var minimumDate: Date {
        Calendar.current.startOfDay(for: .now)
    }

    var body: some View {
        Form {
            Section {
                DatePicker(
                    "Preferred Date",
                    selection: $viewModel.draft.preferredDate,
                    in: minimumDate...,
                    displayedComponents: .date
                )
                .datePickerStyle(.graphical)
                .accessibilityLabel("Preferred date")
            }

            Section {
                Picker("Time Window", selection: $viewModel.draft.timeWindow) {
                    ForEach(TimeWindow.allCases) { window in
                        Text(window.label).tag(window)
                    }
                }
                .pickerStyle(.inline)
                .labelsHidden()
            } header: {
                Text("Preferred Time")
            } footer: {
                Text("We'll confirm your exact arrival window when we call or email you back.")
            }
        }
        .scrollContentBackground(.hidden)
        .background(AppTheme.background)
    }
}