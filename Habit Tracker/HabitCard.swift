import SwiftUI

struct HabitCard: View {
    let habit: Habit
    
    var body: some View {
        HStack(spacing: 16) {
            ZStack {
                Circle()
                    .fill(Color(hex: habit.colorHex).opacity(0.1))
                    .frame(width: 48, height: 48)
                
                Image(systemName: habit.iconName)
                    .foregroundColor(Color(hex: habit.colorHex))
                    .font(.system(size: 20, weight: .semibold))
            }
            
            VStack(alignment: .leading, spacing: 4) {
                Text(habit.title)
                    .font(.system(size: 16, weight: .bold))
                    .foregroundColor(Theme.text)
                
                Text(habit.subtitle)
                    .font(.system(size: 14))
                    .foregroundColor(Theme.secondaryText)
            }
            
            Spacer()
            
            VStack(alignment: .trailing, spacing: 4) {
                Text("\(habit.currentStreak)d streak")
                    .font(.system(size: 12, weight: .medium))
                    .foregroundColor(Theme.accent)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(Theme.accent.opacity(0.1))
                    .cornerRadius(8)
            }
        }
        .padding(Theme.padding)
        .background(Color.white)
        .cornerRadius(Theme.cornerRadius)
        .shadow(color: Color.black.opacity(0.05), radius: 10, x: 0, y: 5)
    }
}
