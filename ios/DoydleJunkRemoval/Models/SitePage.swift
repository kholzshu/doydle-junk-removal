import Foundation

enum SitePage: String, CaseIterable, Identifiable, Hashable {
    case home = "index"
    case dumpsterRental = "dumpster-rental"
    case junkRemoval = "junk-removal"
    case trashPickup = "trash-pickup"
    case estimates = "estimates"
    case booking = "booking"
    case about = "about"
    case contact = "contact"

    var id: String { rawValue }

    var title: String {
        switch self {
        case .home: "Home"
        case .dumpsterRental: "Dumpster Rental"
        case .junkRemoval: "Junk Removal"
        case .trashPickup: "Trash Pickup"
        case .estimates: "Free Estimate"
        case .booking: "Book Now"
        case .about: "Our Team"
        case .contact: "Contact"
        }
    }

    var tabIcon: String {
        switch self {
        case .home: "house.fill"
        case .dumpsterRental, .junkRemoval, .trashPickup: "shippingbox.fill"
        case .estimates: "dollarsign.circle.fill"
        case .booking: "calendar.badge.plus"
        case .about: "person.3.fill"
        case .contact: "phone.fill"
        }
    }

    var fileName: String { "\(rawValue).html" }

    static let servicePages: [SitePage] = [
        .dumpsterRental,
        .junkRemoval,
        .trashPickup,
    ]

    static func from(path: String) -> SitePage? {
        let normalized = path
            .split(separator: "#")
            .first
            .map(String.init)?
            .lowercased() ?? path.lowercased()

        let base = (normalized as NSString).lastPathComponent
            .replacingOccurrences(of: ".html", with: "")

        return SitePage(rawValue: base)
    }
}