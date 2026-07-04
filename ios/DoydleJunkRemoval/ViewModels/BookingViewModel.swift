import MessageUI
import Observation
import UIKit

@Observable
final class BookingViewModel {
    var draft = BookingDraft()
    var currentStep: BookingStep = .service
    var showMailComposer = false
    var showShareSheet = false
    var showConfirmation = false
    var mailResult: MFMailComposeResult?

    var canUseMail: Bool {
        MFMailComposeViewController.canSendMail()
    }

    func canAdvance(from step: BookingStep) -> Bool {
        switch step {
        case .service:
            draft.clientType != nil && draft.serviceType != nil
        case .schedule:
            draft.preferredDate >= Calendar.current.startOfDay(for: .now)
        case .photos:
            !draft.photos.isEmpty
        case .details:
            !draft.itemsDescription.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
        case .contact:
            isContactValid
        case .review:
            true
        }
    }

    var isContactValid: Bool {
        !draft.firstName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
            && !draft.lastName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
            && !draft.phone.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
            && isValidEmail(draft.email)
            && !draft.address.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

    func advance() {
        guard let next = BookingStep(rawValue: currentStep.rawValue + 1) else { return }
        currentStep = next
    }

    func goBack() {
        guard let previous = BookingStep(rawValue: currentStep.rawValue - 1) else { return }
        currentStep = previous
    }

    func addPhotos(_ images: [UIImage]) {
        let remaining = BookingDraft.maxPhotos - draft.photos.count
        guard remaining > 0 else { return }
        draft.photos.append(contentsOf: images.prefix(remaining))
    }

    func removePhoto(at index: Int) {
        guard draft.photos.indices.contains(index) else { return }
        draft.photos.remove(at: index)
    }

    func submit() {
        if canUseMail {
            showMailComposer = true
        } else {
            showShareSheet = true
        }
    }

    func handleMailResult(_ result: MFMailComposeResult) {
        mailResult = result
        showMailComposer = false
        guard result == .sent else { return }
        UIImpactFeedbackGenerator(style: .medium).impactOccurred()
        showConfirmation = true
    }

    func reset() {
        draft = BookingDraft()
        currentStep = .service
        showConfirmation = false
        mailResult = nil
    }

    var mailSubject: String {
        let service = draft.serviceType?.label ?? "Service"
        return "Booking Request #\(draft.bookingID) — \(service)"
    }

    var mailBody: String {
        let dateFormatter = DateFormatter()
        dateFormatter.dateStyle = .long

        var lines = [
            "DOYDLE JUNK REMOVAL — BOOKING REQUEST",
            "=====================================",
            "",
            "Booking ID: \(draft.bookingID)",
            "",
            "SERVICE",
            "-------",
            "Client Type: \(draft.clientType?.label ?? "—")",
            "Service: \(draft.serviceType?.label ?? "—")",
            "",
            "SCHEDULE",
            "--------",
            "Preferred Date: \(dateFormatter.string(from: draft.preferredDate))",
            "Preferred Time: \(draft.timeWindow.label)",
            "",
            "ITEMS TO REMOVE",
            "---------------",
            draft.itemsDescription,
            "",
        ]

        let access = draft.accessNotes.trimmingCharacters(in: .whitespacesAndNewlines)
        if !access.isEmpty {
            lines += ["ACCESS NOTES", "------------", access, ""]
        }

        lines += [
            "CONTACT",
            "-------",
            "Name: \(draft.firstName) \(draft.lastName)",
            "Phone: \(draft.phone)",
            "Email: \(draft.email)",
            "Address: \(draft.address)",
            "",
            "PHOTOS",
            "------",
            "\(draft.photos.count) photo(s) attached",
            "",
            "— Sent via Doydle iOS App",
        ]

        return lines.joined(separator: "\n")
    }

    var photoAttachments: [(data: Data, filename: String)] {
        draft.photos.enumerated().compactMap { index, image in
            guard let data = ImageCompressor.jpegData(from: image) else { return nil }
            return (data, "junk-photo-\(index + 1).jpg")
        }
    }

    private func isValidEmail(_ email: String) -> Bool {
        let trimmed = email.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return false }
        let pattern = #"^[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$"#
        return trimmed.range(of: pattern, options: .regularExpression) != nil
    }
}

enum ImageCompressor {
    static func jpegData(from image: UIImage, maxLongEdge: CGFloat = 1200, quality: CGFloat = 0.7) -> Data? {
        let scaled = scale(image, maxLongEdge: maxLongEdge)
        return scaled.jpegData(compressionQuality: quality)
    }

    private static func scale(_ image: UIImage, maxLongEdge: CGFloat) -> UIImage {
        let size = image.size
        let longEdge = max(size.width, size.height)
        guard longEdge > maxLongEdge else { return image }

        let scale = maxLongEdge / longEdge
        let newSize = CGSize(width: size.width * scale, height: size.height * scale)
        let renderer = UIGraphicsImageRenderer(size: newSize)
        return renderer.image { _ in
            image.draw(in: CGRect(origin: .zero, size: newSize))
        }
    }
}