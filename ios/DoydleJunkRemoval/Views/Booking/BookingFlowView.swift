import MessageUI
import SwiftUI

struct BookingFlowView: View {
    @State private var viewModel = BookingViewModel()

    var body: some View {
        NavigationStack {
            Group {
                if viewModel.showConfirmation {
                    BookingConfirmationView(
                        bookingID: viewModel.draft.bookingID,
                        wasSent: viewModel.mailResult == .sent
                    ) {
                        viewModel.reset()
                    }
                } else {
                    bookingContent
                }
            }
            .navigationTitle(viewModel.showConfirmation ? "Confirmed" : viewModel.currentStep.title)
            .navigationBarTitleDisplayMode(.inline)
            .toolbarBackground(AppTheme.green, for: .navigationBar)
            .toolbarBackground(.visible, for: .navigationBar)
            .toolbarColorScheme(.dark, for: .navigationBar)
            .toolbar {
                if !viewModel.showConfirmation {
                    ToolbarItemGroup(placement: .topBarTrailing) {
                        Link(destination: URL(string: "tel:5558675309")!) {
                            Image(systemName: "phone.fill")
                        }
                        Link(destination: URL(string: "mailto:hello@doydlejunk.com")!) {
                            Image(systemName: "envelope.fill")
                        }
                    }
                }
            }
            .safeAreaInset(edge: .top, spacing: 0) {
                if !viewModel.showConfirmation {
                    BookingProgressBar(currentStep: viewModel.currentStep)
                        .padding(.vertical, 8)
                        .background(AppTheme.background)
                }
            }
            .safeAreaInset(edge: .bottom) {
                if !viewModel.showConfirmation {
                    bottomBar
                }
            }
            .sheet(isPresented: $viewModel.showMailComposer) {
                MailComposeView(
                    recipients: [BookingDraft.dispatchEmail],
                    subject: viewModel.mailSubject,
                    body: viewModel.mailBody,
                    attachments: viewModel.photoAttachments.map { ($0.data, "image/jpeg", $0.filename) },
                    onFinish: viewModel.handleMailResult
                )
            }
            .sheet(isPresented: $viewModel.showShareSheet) {
                ShareSheetView(items: shareItems) {
                    viewModel.showShareSheet = false
                    viewModel.showConfirmation = true
                }
            }
        }
    }

    @ViewBuilder
    private var bookingContent: some View {
        switch viewModel.currentStep {
        case .service:
            BookingServiceStep(viewModel: viewModel)
        case .schedule:
            BookingScheduleStep(viewModel: viewModel)
        case .photos:
            BookingPhotosStep(viewModel: viewModel)
        case .details:
            BookingDetailsStep(viewModel: viewModel)
        case .contact:
            BookingContactStep(viewModel: viewModel)
        case .review:
            BookingReviewStep(viewModel: viewModel)
        }
    }

    private var bottomBar: some View {
        HStack(spacing: 12) {
            if viewModel.currentStep != .service {
                Button("Back") {
                    viewModel.goBack()
                }
                .buttonStyle(.bordered)
                .tint(AppTheme.green)
            }

            BookingPrimaryButton(
                title: viewModel.currentStep == .review ? "Submit Request" : "Continue",
                isEnabled: viewModel.canAdvance(from: viewModel.currentStep)
            ) {
                if viewModel.currentStep == .review {
                    viewModel.submit()
                } else {
                    viewModel.advance()
                }
            }
        }
        .padding()
        .background(.ultraThinMaterial)
    }

    private var shareItems: [Any] {
        var items: [Any] = [viewModel.mailBody]
        items.append(contentsOf: viewModel.draft.photos)
        return items
    }
}