import SwiftUI

struct BookingConfirmationView: View {
    let bookingID: String
    let wasSent: Bool
    let onDone: () -> Void

    var body: some View {
        VStack(spacing: 24) {
            Spacer()

            Image(systemName: wasSent ? "checkmark.circle.fill" : "paperplane.circle.fill")
                .font(.system(size: 72))
                .foregroundStyle(AppTheme.green)
                .accessibilityHidden(true)

            VStack(spacing: 8) {
                Text(wasSent ? "Request Sent!" : "Request Ready")
                    .font(.title2.weight(.bold))

                Text(wasSent
                     ? "We've received your booking request. Our dispatch team will call or email within 2 hours to confirm your appointment."
                     : "Your booking details are ready. Send them to our team to complete your request.")
                    .font(.subheadline)
                    .foregroundStyle(AppTheme.secondaryText)
                    .multilineTextAlignment(.center)
            }

            Text("Reference #\(bookingID)")
                .font(.headline)
                .padding(.horizontal, 16)
                .padding(.vertical, 8)
                .background(AppTheme.greenLight.opacity(0.4))
                .clipShape(Capsule())

            Spacer()

            VStack(spacing: 12) {
                Link(destination: URL(string: "tel:5558675309")!) {
                    Label("Call (555) 867-5309", systemImage: "phone.fill")
                        .font(.subheadline.weight(.semibold))
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 12)
                }
                .buttonStyle(.bordered)
                .tint(AppTheme.green)

                BookingPrimaryButton(title: "Book Another Pickup", action: onDone)
            }
            .padding(.horizontal)
            .padding(.bottom)
        }
        .padding()
        .background(AppTheme.background)
        .navigationBarBackButtonHidden(true)
    }
}