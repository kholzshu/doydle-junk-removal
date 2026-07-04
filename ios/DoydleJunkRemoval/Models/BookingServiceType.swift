import Foundation

enum BookingServiceType: String, CaseIterable, Identifiable {
    case junkRemoval
    case boxTruck
    case dumpster10
    case dumpster15
    case dumpster20
    case dumpster30
    case trashOneTime
    case trashRecurring

    var id: String { rawValue }

    var label: String {
        switch self {
        case .junkRemoval: "Full-Service Junk Removal"
        case .boxTruck: "24ft Box Truck — ~1,350 cu ft"
        case .dumpster10: "Dumpster — 10 Yard / 270 cu ft"
        case .dumpster15: "Dumpster — 15 Yard / 405 cu ft"
        case .dumpster20: "Dumpster — 20 Yard / 540 cu ft"
        case .dumpster30: "Dumpster — 30 Yard / 810 cu ft"
        case .trashOneTime: "Trash Pickup — One-Time"
        case .trashRecurring: "Trash Pickup — Recurring"
        }
    }

    static let junkRemovalGroup: [BookingServiceType] = [.junkRemoval, .boxTruck]
    static let dumpsterGroup: [BookingServiceType] = [.dumpster10, .dumpster15, .dumpster20, .dumpster30]
    static let trashGroup: [BookingServiceType] = [.trashOneTime, .trashRecurring]
}