import Combine

@MainActor
final class FoodSearchViewModel: ObservableObject {
    @Published var query = ""
    @Published var results: [FoodResult] = []
    private let api: FoodAPI
    private var task: Task<Void, Never>?

    init(api: FoodAPI) { self.api = api }

    func startBinding() {
        task?.cancel()
        task = Task { [weak self] in
            guard let self else { return }
            for await q in $query.values {
                try? await Task.sleep(nanoseconds: 350_000_000)  // debounce 350ms
                guard !Task.isCancelled else { return }
                do { self.results = try await self.api.searchFoods(query: q) } catch { self.results = [] }
            }
        }
    }
}
