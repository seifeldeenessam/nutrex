import Foundation
import SwiftData

enum MealType: String, Codable, CaseIterable { case breakfast, lunch, dinner, snack }

@Model
final class Meal: Identifiable {
    var id: UUID
    var date: Date
    var mealType: MealType
    var foodName: String
    var foodId: String?  // link to FoodItem if stored
    var quantity: Double  // in grams (or “servings”, but grams gives easy math)
    // Nutrients captured at log-time (so changes in DB don’t retroactively alter history)
    var calories: Double
    var protein: Double
    var carbs: Double
    var fat: Double

    init(
        id: UUID = UUID(),
        date: Date,
        mealType: MealType,
        foodName: String,
        foodId: String?,
        quantity: Double,
        calories: Double,
        protein: Double,
        carbs: Double,
        fat: Double
    ) {
        self.id = id
        self.date = date
        self.mealType = mealType
        self.foodName = foodName
        self.foodId = foodId
        self.quantity = quantity
        self.calories = calories
        self.protein = protein
        self.carbs = carbs
        self.fat = fat
    }
}
