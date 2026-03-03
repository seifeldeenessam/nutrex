import SwiftUI

struct NutritionHomeView: View {
    @StateObject private var vm = FoodSearchViewModel(api: StubFoodAPI())
    @Environment(\.modelContext) private var ctx
    @State private var mealType: MealType = .lunch

    var body: some View {
        NavigationStack {
            VStack {
                Picker("Meal", selection: $mealType) {
                    ForEach(MealType.allCases, id: \.self) { Text($0.rawValue.capitalized).tag($0) }
                }.pickerStyle(.segmented)

                List(vm.results) { food in
                    NavigationLink(food.name) {
                        FoodDetailView(food: food, mealType: mealType)
                    }
                }
            }
            .navigationTitle("Nutrition")
        }
        .searchable(text: $vm.query, placement: .navigationBarDrawer(displayMode: .always))
        .onAppear { vm.startBinding() }
    }
}
