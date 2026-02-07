import SwiftUI

struct MonthlyProgressView: View {
    // Sample habits for the grid
    let habits: [Habit] = [
        Habit(title: "Yoga", subtitle: "", iconName: "figure.yoga", colorHex: "2bee8c", dailyGoal: "", currentStreak: 0, bestStreak: 0, completionHistory: [:]),
        Habit(title: "Running", subtitle: "", iconName: "figure.run", colorHex: "2bee8c", dailyGoal: "", currentStreak: 0, bestStreak: 0, completionHistory: [:]),
        Habit(title: "Water", subtitle: "", iconName: "drop.fill", colorHex: "2bee8c", dailyGoal: "", currentStreak: 0, bestStreak: 0, completionHistory: [:])
    ]
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                IconProgressGrid(habits: habits)
                    .padding(.horizontal)
                
                // Stats summary cards
                HStack(spacing: 16) {
                    StatSummarySmall(title: "Streak", value: "15d", icon: "flame.fill", color: .orange)
                    StatSummarySmall(title: "Done", value: "88%", icon: "checkmark.circle.fill", color: Theme.accent)
                    StatSummarySmall(title: "Best", value: "22d", icon: "star.fill", color: .yellow)
                }
                .padding(.horizontal)
            }
            .padding(.vertical)
        }
        .background(Theme.secondaryBackground.ignoresSafeArea())
    }
}

struct StatSummarySmall: View {
    let title: String
    let value: String
    let icon: String
    let color: Color
    
    var body: some View {
        VStack(spacing: 8) {
            Image(systemName: icon)
                .foregroundColor(color)
            Text(value)
                .font(.system(size: 18, weight: .bold))
            Text(title)
                .font(.system(size: 12))
                .foregroundColor(Theme.secondaryText)
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(Color.white)
        .cornerRadius(Theme.cornerRadius)
    }
}
