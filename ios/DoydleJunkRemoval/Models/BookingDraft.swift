import UIKit

struct BookingDraft {
    static let maxPhotos = 8
    static let dispatchEmail = "hello@doydlejunk.com"

    let bookingID: String

    var clientType: ClientType?
    var serviceType: BookingServiceType?
    var preferredDate: Date = .now
    var timeWindow: TimeWindow = .morning
    var photos: [UIImage] = []
    var itemsDescription: String = ""
    var accessNotes: String = ""
    var firstName: String = ""
    var lastName: String = ""
    var phone: String = ""
    var email: String = ""
    var address: String = ""

    init() {
        bookingID = String(UUID().uuidString.prefix(6).uppercased())
    }
}

enum BookingStep: Int, CaseIterable, Identifiable {
    case service
    case schedule
    case photos
    case details
    case contact
    case review

    var id: Int { rawValue }

    var title: String {
        switch self {
        case .service: "Service"
        case .schedule: "Schedule"
        case .photos: "Photos"
        case .details: "Details"
        case .contact: "Contact"
        case .review: "Review"
        }
    }

    var stepNumber: Int { rawValue + 1 }
    static var totalSteps: Int { allCases.count }
}