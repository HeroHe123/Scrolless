import Foundation
import SwiftData

enum DisruptionType: String, Codable, CaseIterable {
    case appUsageDetected
    case manualOverride
    case lateSleepStart
    case repeatedSnooze
}

@Model
final class DisruptionEvent {
    var id: UUID
    var timestamp: Date
    var typeRawValue: String
    var detail: String?

    var type: DisruptionType {
        get { DisruptionType(rawValue: typeRawValue) ?? .appUsageDetected }
        set { typeRawValue = newValue.rawValue }
    }

    init(
        id: UUID = UUID(),
        timestamp: Date = .now,
        type: DisruptionType,
        detail: String? = nil
    ) {
        self.id = id
        self.timestamp = timestamp
        self.typeRawValue = type.rawValue
        self.detail = detail
    }
}
