import SwiftData
import SwiftUI

struct DailySummaryView: View {
    @Query private var entries: [Meal]
    @State private var date = Date()

    init() {
        let dayStart = Calendar.current.startOfDay(for: Date())
        let dayEnd = Calendar.current.date(byAdding: .day, value: 1, to: dayStart)!
        _entries = Query(
            filter: #Predicate<Meal> { e in
                e.date >= dayStart && e.date < dayEnd
            },
            sort: \.date
        )
    }

    var totals: (kcal: Double, p: Double, c: Double, f: Double) {
        entries.reduce((0, 0, 0, 0)) { acc, e in
            (acc.0 + e.calories, acc.1 + e.protein, acc.2 + e.carbs, acc.3 + e.fat)
        }
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Today").font(.headline)
            Grid {
                GridRow {
                    Text("Calories")
                    Text("\(Int(totals.kcal)) kcal")
                }
                GridRow {
                    Text("Protein")
                    Text(String(format: "%.1f g", totals.p))
                }
                GridRow {
                    Text("Carbs")
                    Text(String(format: "%.1f g", totals.c))
                }
                GridRow {
                    Text("Fat")
                    Text(String(format: "%.1f g", totals.f))
                }
            }
            List {
                ForEach(MealType.allCases, id: \.self) { mt in
                    Section(mt.rawValue.capitalized) {
                        ForEach(entries.filter { $0.mealType == mt }) { e in
                            HStack {
                                VStack(alignment: .leading) {
                                    Text(e.foodName)
                                    Text("\(Int(e.quantity)) g")
                                        .font(.caption).foregroundStyle(.secondary)
                                }
                                Spacer()
                                Text("\(Int(e.calories)) kcal")
                            }
                        }
                    }
                }
            }
        }
        .padding()
        .navigationTitle("Daily Summary")
    }
}
