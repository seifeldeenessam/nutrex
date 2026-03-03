import SwiftData
import SwiftUI

@main
struct NutrexApp: App {
    var body: some Scene {
        WindowGroup {
            RootTabView()
                .modelContainer(for: [
                    Food.self, Meal.self,
                    WorkoutPlan.self, WorkoutSession.self, Exercise.self, ExerciseSet.self,
                ])
        }
    }
}

struct RootTabView: View {
    var body: some View {
        TabView {
            NutritionHomeView()
                .tabItem { Label("Nutrition", systemImage: "fork.knife") }
            WorkoutsHomeView()
                .tabItem { Label("Workouts", systemImage: "dumbbell") }
        }
    }
}
