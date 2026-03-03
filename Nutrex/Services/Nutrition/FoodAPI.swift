import Foundation

struct FoodResult: Identifiable, Decodable {
    let id: String
    let name: String
    let brand: String?
    let calories: Double  // nutrients per 100g
    let protein: Double  // nutrients per 100g
    let carbs: Double  // nutrients per 100g
    let fat: Double  // nutrients per 100g
}

protocol FoodAPI {
    func searchFoods(query: String) async throws -> [FoodResult]
    func getFood(id: String) async throws -> FoodResult
}

final class StubFoodAPI: FoodAPI {
    func searchFoods(query: String) async throws -> [FoodResult] {
        guard !query.isEmpty else { return [] }
        return [
            .init(id: "apple", name: "Apple, raw", brand: nil, calories: 52, protein: 0.3, carbs: 14, fat: 0.2),
            .init(id: "oats", name: "Oats, rolled", brand: nil, calories: 389, protein: 16.9, carbs: 66.3, fat: 6.9),
        ].filter { $0.name.localizedCaseInsensitiveContains(query) }
    }
    func getFood(id: String) async throws -> FoodResult { try await searchFoods(query: id).first! }
}
