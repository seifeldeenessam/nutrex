import SwiftData
import SwiftUI

struct PlanDetailView: View {
    @Environment(\.modelContext) private var ctx
    @State var plan: WorkoutPlan
    @State private var newExercise = ""

    var body: some View {
        Form {
            Section("Exercises") {
                ForEach(plan.exercises) { ex in
                    NavigationLink(ex.name) { ExerciseEditorView(exercise: ex) }
                }.onDelete { idx in idx.map { plan.exercises[$0] }.forEach(ctx.delete) }

                HStack {
                    TextField("Add exercise", text: $newExercise)
                    Button("Add") {
                        guard !newExercise.isEmpty else { return }
                        plan.exercises.append(Exercise(name: newExercise))
                        newExercise = ""
                        try? ctx.save()
                    }
                }
            }
            Section {
                NavigationLink("Start Session") { SessionRunnerView(plan: plan) }
            }
        }
        .navigationTitle(plan.name)
    }
}
