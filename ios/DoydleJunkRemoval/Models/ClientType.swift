import Foundation

enum ClientType: String, CaseIterable, Identifiable {
    case residential
    case commercial

    var id: String { rawValue }

    var label: String {
        switch self {
        case .residential: "Residential"
        case .commercial: "Commercial"
        }
    }
}