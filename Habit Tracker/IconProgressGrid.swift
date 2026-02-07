import SwiftUI

struct IconProgressGrid: View {
    let habits: [Habit]
    let daysInMonth: Int = 30 // Simplified for design
    
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text("September 2023")
                .font(.system(size: 24, weight: .bold))
                .foregroundColor(Theme.text)
            
            Text("Consistency View")
                .font(.system(size: 16))
                .foregroundColor(Theme.secondaryText)
            
            LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 10), count: 7), spacing: 10) {
                ForEach(0..<daysInMonth, id: \.self) { day in
                    ZStack {
                        RoundedRectangle(cornerRadius: 8)
                            .fill(day % 3 == 0 ? Theme.accent.opacity(0.1) : Color.gray.opacity(0.05))
                            .aspectRatio(1, contentMode: .fit)
                        
                        if day % 3 == 0 {
                            Image(systemName: habits[day % habits.count].iconName)
                                .foregroundColor(Theme.accent)
                                .font(.system(size: 14))
                        } else {
                            Circle()
                                .fill(Color.gray.opacity(0.2))
                                .frame(width: 4, height: 4)
                        }
                    }
                }
            }
            
            VStack(alignment: .leading, spacing: 12) {
                Text("Monthly Insight")
                    .font(.system(size: 16, weight: .bold))
                
                Text("You're 15% more consistent with Morning Yoga than last month! Keep it up.")
                    .font(.system(size: 14))
                    .foregroundColor(Theme.secondaryText)
                    .padding()
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Theme.accent.opacity(0.05))
                    .cornerRadius(Theme.cornerRadius)
            }
            .padding(.top, 10)
        }
        .padding(Theme.padding)
        .background(Color.white)
        .cornerRadius(Theme.cornerRadius)
    }
}
