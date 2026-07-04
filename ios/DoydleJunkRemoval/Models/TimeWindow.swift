import Foundation

enum TimeWindow: String, CaseIterable, Identifiable {
    case morning
    case afternoon
    case evening

    var id: String { rawValue }

    var label: String {
        switch self {
        case .morning: "Morning (8am – 12pm)"
        case .afternoon: "Afternoon (12pm – 4pm)"
        case .evening: "Evening (4pm – 7pm)"
        }
    }
}