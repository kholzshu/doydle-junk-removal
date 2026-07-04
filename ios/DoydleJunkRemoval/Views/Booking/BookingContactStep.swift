import SwiftUI

struct BookingContactStep: View {
    @Bindable var viewModel: BookingViewModel

    var body: some View {
        Form {
            Section("Your Info") {
                TextField("First Name", text: $viewModel.draft.firstName)
                    .textContentType(.givenName)
                    .autocorrectionDisabled()

                TextField("Last Name", text: $viewModel.draft.lastName)
                    .textContentType(.familyName)
                    .autocorrectionDisabled()

                TextField("Phone", text: $viewModel.draft.phone)
                    .textContentType(.telephoneNumber)
                    .keyboardType(.phonePad)

                TextField("Email", text: $viewModel.draft.email)
                    .textContentType(.emailAddress)
                    .keyboardType(.emailAddress)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
            }

            Section("Service Location") {
                TextField("Street, city, zip", text: $viewModel.draft.address, axis: .vertical)
                    .textContentType(.fullStreetAddress)
                    .lineLimit(2...4)
            }
        }
        .scrollContentBackground(.hidden)
        .background(AppTheme.background)
        .scrollDismissesKeyboard(.interactively)
    }
}