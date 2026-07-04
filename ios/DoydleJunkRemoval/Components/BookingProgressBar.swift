import SwiftUI

struct BookingProgressBar: View {
    let currentStep: BookingStep

    var body: some View {
        HStack(spacing: 4) {
            ForEach(BookingStep.allCases) { step in
                Capsule()
                    .fill(step.rawValue <= currentStep.rawValue ? AppTheme.green : AppTheme.greenLight.opacity(0.5))
                    .frame(height: 4)
                    .accessibilityHidden(true)
            }
        }
        .padding(.horizontal)
        .accessibilityLabel("Step \(currentStep.stepNumber) of \(BookingStep.totalSteps): \(currentStep.title)")
    }
}