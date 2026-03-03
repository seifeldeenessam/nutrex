import Foundation
import SwiftData

@Model
final class WorkoutPlan: Identifiable {
    var id: UUID
    var name: String  // e.g., "Push", "Pull", "Legs"
    @Relationship(deleteRule: .cascade) var exercises: [Exercise]
    init(id: UUID = UUID(), name: String, exercises: [Exercise] = []) {
        self.id = id
        self.name = name
        self.exercises = exercises
    }
}
