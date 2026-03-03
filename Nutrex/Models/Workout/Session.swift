import Foundation
import SwiftData

@Model
final class WorkoutSession: Identifiable {
    var id: UUID
    var planName: String
    var start: Date
    var end: Date?
    var elapsedSeconds: Int  // snapshot every few seconds or compute on end; this makes history simple
    init(id: UUID = UUID(), planName: String, start: Date = .now, end: Date? = nil, elapsedSeconds: Int = 0) {
        self.id = id
        self.planName = planName
        self.start = start
        self.end = end
        self.elapsedSeconds = elapsedSeconds
    }
}
