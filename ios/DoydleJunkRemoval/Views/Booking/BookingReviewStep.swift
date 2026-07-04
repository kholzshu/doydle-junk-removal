import SwiftUI

struct BookingReviewStep: View {
    let viewModel: BookingViewModel

    private var dateFormatter: DateFormatter {
        let formatter = DateFormatter()
        formatter.dateStyle = .long
        return formatter
    }

    var body: some View {
        Form {
            Section("Booking #\(viewModel.draft.bookingID)") {
                ReviewRow(label: "Client", value: viewModel.draft.clientType?.label)
                ReviewRow(label: "Service", value: viewModel.draft.serviceType?.label)
            }

            Section("Schedule") {
                ReviewRow(label: "Date", value: dateFormatter.string(from: viewModel.draft.preferredDate))
                ReviewRow(label: "Time", value: viewModel.draft.timeWindow.label)
            }

            Section("Photos") {
                ReviewRow(label: "Attached", value: "\(viewModel.draft.photos.count) photo(s)")
            }

            Section("Details") {
                ReviewRow(label: "Items", value: viewModel.draft.itemsDescription, multiline: true)
                if !viewModel.draft.accessNotes.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                    ReviewRow(label: "Access", value: viewModel.draft.accessNotes, multiline: true)
                }
            }

            Section("Contact") {
                ReviewRow(label: "Name", value: "\(viewModel.draft.firstName) \(viewModel.draft.lastName)")
                ReviewRow(label: "Phone", value: viewModel.draft.phone)
                ReviewRow(label: "Email", value: viewModel.draft.email)
                ReviewRow(label: "Address", value: viewModel.draft.address, multiline: true)
            }

            if !viewModel.canUseMail {
                Section {
                    Label("Mail isn't configured on this device. You'll share your request instead.", systemImage: "info.circle")
                        .font(.footnote)
                        .foregroundStyle(AppTheme.secondaryText)
                }
            }
        }
        .scrollContentBackground(.hidden)
        .background(AppTheme.background)
    }
}

private struct ReviewRow: View {
    let label: String
    let value: String?
    var multiline: Bool = false

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(label)
                .font(.caption)
                .foregroundStyle(AppTheme.secondaryText)
            Text(value ?? "—")
                .font(.body)
                .fixedSize(horizontal: false, vertical: multiline)
        }
    }
}