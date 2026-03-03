import SwiftData
import SwiftUI

struct FoodDetailView: View {
    let food: FoodResult
    let mealType: MealType
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var ctx
    @State private var grams: Double = 100

    var per100: (kcal: Double, p: Double, c: Double, f: Double) {
        (food.calories, food.protein, food.carbs, food.fat)
    }
    var scaled: (kcal: Double, p: Double, c: Double, f: Double) {
        let ratio = grams / 100.0
        return (per100.kcal * ratio, per100.p * ratio, per100.c * ratio, per100.f * ratio)
    }

    var body: some View {
        Form {
            Section("Serving") {
                HStack {
                    Text("Grams")
                    Spacer()
                    Stepper(value: $grams, in: 1...1500, step: 5) { Text("\(Int(grams)) g") }
                }
            }
            Section("Macros for this serving") {
                LabeledContent("Calories", value: String(format: "%.0f kcal", scaled.kcal))
                LabeledContent("Protein", value: String(format: "%.1f g", scaled.p))
                LabeledContent("Carbs", value: String(format: "%.1f g", scaled.c))
                LabeledContent("Fat", value: String(format: "%.1f g", scaled.f))
            }
            Button {
                let entry = Meal(
                    date: Date(),
                    mealType: mealType,
                    foodName: food.name,
                    foodId: food.id,
                    quantity: grams,
                    calories: scaled.kcal,
                    protein: scaled.p,
                    carbs: scaled.c,
                    fat: scaled.f
                )

                ctx.insert(entry)
                try? ctx.save()
                dismiss()
            } label: {
                Label("Add to \(mealType.rawValue.capitalized)", systemImage: "plus.circle.fill")
            }
        }
        .navigationTitle(food.name)
    }
}
