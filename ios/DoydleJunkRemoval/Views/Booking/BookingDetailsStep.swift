import SwiftUI

struct BookingDetailsStep: View {
    @Bindable var viewModel: BookingViewModel

    var body: some View {
        Form {
            Section {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Items to Remove")
                        .font(.subheadline.weight(.medium))
                    TextEditor(text: $viewModel.draft.itemsDescription)
                        .frame(minHeight: 120)
                        .accessibilityLabel("Items to remove")
                }
            } footer: {
                Text("Describe what's being picked up — e.g. garage cleanout, 3 mattresses, construction debris.")
            }

            Section {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Access Notes (Optional)")
                        .font(.subheadline.weight(.medium))
                    TextEditor(text: $viewModel.draft.accessNotes)
                        .frame(minHeight: 80)
                        .accessibilityLabel("Access notes")
                }
            } footer: {
                Text("Gate codes, driveway instructions, or where items are located on the property.")
            }
        }
        .scrollContentBackground(.hidden)
        .background(AppTheme.background)
        .scrollDismissesKeyboard(.interactively)
    }
}