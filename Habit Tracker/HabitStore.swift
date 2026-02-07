import Foundation
import Combine

class HabitStore: ObservableObject {
    @Published var habits: [Habit] = [
        Habit(title: "Drink 2L Water", subtitle: "Hydration goal", iconName: "drop.fill", colorHex: "3498db", dailyGoal: "2L", currentStreak: 5, bestStreak: 12, completionHistory: [:]),
        Habit(title: "Meditation", subtitle: "Mindfulness", iconName: "leaf.fill", colorHex: "2ecc71", dailyGoal: "10 mins", currentStreak: 3, bestStreak: 7, completionHistory: [:]),
        Habit(title: "Read 20 Mins", subtitle: "Knowledge", iconName: "book.fill", colorHex: "f1c40f", dailyGoal: "20 mins", currentStreak: 8, bestStreak: 8, completionHistory: [:]),
        Habit(title: "Morning Gym", subtitle: "Active lifestyle", iconName: "figure.run", colorHex: "e74c3c", dailyGoal: "45 mins", currentStreak: 2, bestStreak: 5, completionHistory: [:]),
        Habit(title: "Sleep by 11PM", subtitle: "Recovery", iconName: "moon.fill", colorHex: "9b59b6", dailyGoal: "11:00 PM", currentStreak: 10, bestStreak: 15, completionHistory: [:]),
        Habit(title: "Side Project", subtitle: "Career growth", iconName: "hammer.fill", colorHex: "34495e", dailyGoal: "1 hour", currentStreak: 1, bestStreak: 4, completionHistory: [:])
    ]
    
    func addHabit(_ habit: Habit) {
        habits.append(habit)
    }
}
