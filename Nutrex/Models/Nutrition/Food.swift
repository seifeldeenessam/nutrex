import Foundation
import SwiftData

@Model
final class Food: Identifiable {
    @Attribute(.unique) var id: String
    var name: String
    var brand: String?
    // per 100g or per serving (choose one canonical basis; here: per 100g)
    var calories: Double
    var protein: Double
    var carbs: Double
    var fat: Double
    var servingSizeGrams: Double?  // if you want to display a default
    init(
        id: String,
        name: String,
        brand: String? = nil,
        calories: Double,
        protein: Double,
        carbs: Double,
        fat: Double,
        servingSizeGrams: Double? = nil
    ) {
        self.id = id
        self.name = name
        self.brand = brand
        self.calories = calories
        self.protein = protein
        self.carbs = carbs
        self.fat = fat
        self.servingSizeGrams = servingSizeGrams
    }
}
