import SwiftUI

struct BookingServiceStep: View {
    @Bindable var viewModel: BookingViewModel

    var body: some View {
        Form {
            Section {
                Picker("Client Type", selection: $viewModel.draft.clientType) {
                    Text("Select client type").tag(Optional<ClientType>.none)
                    ForEach(ClientType.allCases) { type in
                        Text(type.label).tag(Optional(type))
                    }
                }
                .accessibilityLabel("Client type")
            } footer: {
                Text("Residential for homes; commercial for businesses and job sites.")
            }

            serviceSection("Junk Removal", services: BookingServiceType.junkRemovalGroup)
            serviceSection("Dumpster Rental", services: BookingServiceType.dumpsterGroup)
            serviceSection("Trash Pickup", services: BookingServiceType.trashGroup)
        }
        .scrollContentBackground(.hidden)
        .background(AppTheme.background)
    }

    @ViewBuilder
    private func serviceSection(_ title: String, services: [BookingServiceType]) -> some View {
        Section(title) {
            ForEach(services) { service in
                Button {
                    viewModel.draft.serviceType = service
                } label: {
                    HStack {
                        Text(service.label)
                            .foregroundStyle(AppTheme.text)
                        Spacer()
                        if viewModel.draft.serviceType == service {
                            Image(systemName: "checkmark.circle.fill")
                                .foregroundStyle(AppTheme.green)
                        }
                    }
                }
                .accessibilityAddTraits(viewModel.draft.serviceType == service ? .isSelected : [])
            }
        }
    }
}