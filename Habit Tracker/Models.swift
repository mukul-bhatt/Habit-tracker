import Foundation

struct Habit: Identifiable, Codable {
    var id = UUID()
    var title: String
    var subtitle: String
    var iconName: String
    var colorHex: String
    var dailyGoal: String
    var currentStreak: Int
    var bestStreak: Int
    var completionHistory: [Date: Bool]
}

struct DailyStats: Identifiable {
    var id = UUID()
    var date: Date
    var completedCount: Int
    var totalCount: Int
    
    var completionPercentage: Double {
        totalCount > 0 ? Double(completedCount) / Double(totalCount) : 0
    }
}
