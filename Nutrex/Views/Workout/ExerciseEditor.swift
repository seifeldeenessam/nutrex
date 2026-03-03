import SwiftData
import SwiftUI

struct ExerciseEditorView: View {
    @Environment(\.modelContext) private var ctx
    @State var exercise: Exercise
    @State private var reps = 10
    @State private var rest = 90
    @State private var kind: SetKind = .normal
    @State private var equipment: String = ""

    var body: some View {
        Form {
            Section("Details") {
                TextField("Equipment", text: $equipment)
                    .onChange(of: equipment) {
                        exercise.equipment = equipment
                        try? ctx.save()
                    }
            }
            Section("Sets") {
                ForEach(exercise.sets.sorted { $0.order < $1.order }) { s in
                    HStack {
                        Text("#\(s.order) \(s.kind.rawValue.capitalized)")
                        Spacer()
                        Text("\(s.reps) reps · \(s.restSeconds)s")
                            .foregroundStyle(.secondary)
                    }
                }
                HStack {
                    Stepper("Reps: \(reps)", value: $reps, in: 1...30)
                    Stepper("Rest: \(rest)s", value: $rest, in: 15...300, step: 15)
                }
                Picker("Kind", selection: $kind) {
                    ForEach(SetKind.allCases, id: \.self) { Text($0.rawValue.capitalized).tag($0) }
                }.pickerStyle(.segmented)
                Button("Add Set") {
                    let next = (exercise.sets.map(\.order).max() ?? 0) + 1
                    exercise.sets.append(ExerciseSet(order: next, reps: reps, restSeconds: rest, kind: kind))
                    try? ctx.save()
                }
            }
        }
        .onAppear { equipment = exercise.equipment ?? "" }
        .navigationTitle(exercise.name)
    }
}
