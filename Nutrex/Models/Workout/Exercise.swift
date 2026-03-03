import Foundation
import SwiftData

@Model
final class Exercise: Identifiable {
    var id: UUID
    var name: String
    var equipment: String?  // e.g., "Barbell", "Dumbbell", "Machine"
    @Relationship(deleteRule: .cascade) var sets: [ExerciseSet]
    init(id: UUID = UUID(), name: String, equipment: String? = nil, sets: [ExerciseSet] = []) {
        self.id = id
        self.name = name
        self.equipment = equipment
        self.sets = sets
    }
}
