import SwiftData
import SwiftUI

struct WorkoutsHomeView: View {
    @Environment(\.modelContext) private var ctx
    @Query(sort: \WorkoutPlan.name) private var plans: [WorkoutPlan]
    @State private var newName: String = ""

    var body: some View {
        NavigationStack {
            List {
                ForEach(plans) { plan in
                    NavigationLink(plan.name) { PlanDetailView(plan: plan) }
                }.onDelete { idx in
                    idx.map { plans[$0] }.forEach(ctx.delete)
                    try? ctx.save()
                }
            }
            .navigationTitle("Workouts")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        let p = WorkoutPlan(name: ["Push", "Pull", "Legs", "Upper", "Lower"].randomElement()!)
                        ctx.insert(p)
                        try? ctx.save()
                    } label: {
                        Label("Add Plan", systemImage: "plus")
                    }
                }
            }
        }
    }
}
