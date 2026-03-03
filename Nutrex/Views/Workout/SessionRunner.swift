import Combine
import SwiftData
import SwiftUI

final class WorkoutTimer: ObservableObject {
    @Published var elapsed: Int = 0
    private var timer: Timer?
    func start() {
        guard timer == nil else { return }
        timer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { [weak self] _ in
            self?.elapsed += 1
        }
    }
    func stop() {
        timer?.invalidate()
        timer = nil
    }
    func reset() {
        stop()
        elapsed = 0
    }
}

struct SessionRunnerView: View {
    @Environment(\.modelContext) private var ctx
    let plan: WorkoutPlan
    @State private var currentExerciseIdx = 0
    @StateObject private var workoutTimer = WorkoutTimer()

    // rest timer
    @State private var restRemaining: Int = 0
    @State private var restTimer: Timer?

    var exercises: [Exercise] { plan.exercises }
    var currentExercise: Exercise? { exercises.isEmpty ? nil : exercises[currentExerciseIdx] }

    var body: some View {
        VStack(spacing: 12) {
            // Workout timer
            Text(timeString(workoutTimer.elapsed))
                .font(.system(size: 48, weight: .bold, design: .rounded))
                .padding(.top)

            if let ex = currentExercise {
                Text(ex.name).font(.title3)
                List {
                    ForEach(ex.sets.sorted { $0.order < $1.order }) { s in
                        HStack {
                            VStack(alignment: .leading) {
                                Text("#\(s.order) \(s.kind.rawValue.capitalized)")
                                Text("\(s.reps) reps · Rest \(s.restSeconds)s")
                                    .font(.caption).foregroundStyle(.secondary)
                            }
                            Spacer()
                            Button(restRemaining == 0 ? "Start Rest" : "Rest \(restRemaining)s") {
                                startRest(seconds: s.restSeconds)
                            }
                            .buttonStyle(.borderedProminent)
                            .disabled(restRemaining > 0)
                        }
                    }
                }
                HStack {
                    Button("Prev") { currentExerciseIdx = max(0, currentExerciseIdx - 1) }
                        .disabled(currentExerciseIdx == 0)
                    Spacer()
                    Button("Next") { currentExerciseIdx = min(exercises.count - 1, currentExerciseIdx + 1) }
                        .disabled(currentExerciseIdx >= exercises.count - 1)
                }
                .padding(.horizontal)
            } else {
                Text("No exercises in this plan yet.")
            }

            HStack {
                Button("Start") { workoutTimer.start() }
                Button("Pause") { workoutTimer.stop() }
                Button("End Workout") {
                    let session = WorkoutSession(planName: plan.name, start: Date().addingTimeInterval(-Double(workoutTimer.elapsed)), end: .now, elapsedSeconds: workoutTimer.elapsed)
                    ctx.insert(session)
                    try? ctx.save()
                }
            }
            .buttonStyle(.bordered)
            .padding(.bottom)
        }
        .navigationTitle(plan.name)
        .onDisappear {
            workoutTimer.stop()
            restTimer?.invalidate()
        }
    }

    func startRest(seconds: Int) {
        restTimer?.invalidate()
        restRemaining = seconds
        restTimer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { t in
            restRemaining -= 1
            if restRemaining <= 0 { t.invalidate() }
        }
    }

    func timeString(_ sec: Int) -> String {
        let h = sec / 3600
        let m = (sec % 3600) / 60
        let s = sec % 60
        return h > 0 ? String(format: "%d:%02d:%02d", h, m, s) : String(format: "%02d:%02d", m, s)
    }
}
