import Foundation
import SwiftData

enum SetKind: String, Codable, CaseIterable { case warmup, normal, drop }

@Model
final class ExerciseSet: Identifiable {
    var id: UUID
    var order: Int
    var reps: Int
    var restSeconds: Int
    var kind: SetKind
    init(id: UUID = UUID(), order: Int, reps: Int, restSeconds: Int, kind: SetKind) {
        self.id = id
        self.order = order
        self.reps = reps
        self.restSeconds = restSeconds
        self.kind = kind
    }
}
