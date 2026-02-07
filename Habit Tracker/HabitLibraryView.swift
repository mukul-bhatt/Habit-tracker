import SwiftUI

struct HabitLibraryView: View {
    @EnvironmentObject var store: HabitStore
    @State private var showingAddHabit = false
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                HStack {
                    VStack(alignment: .leading) {
                        Text("Habit Library")
                            .font(.system(size: 28, weight: .bold))
                        Text("Track your progress")
                            .font(.system(size: 16))
                            .foregroundColor(Theme.secondaryText)
                    }
                    Spacer()
                    Button(action: {
                        showingAddHabit = true
                    }) {
                        Image(systemName: "plus.circle.fill")
                            .font(.system(size: 32))
                            .foregroundColor(Theme.accent)
                    }
                }
                .padding(.horizontal)
                
                VStack(spacing: 12) {
                    ForEach(store.habits) { habit in
                        HabitCard(habit: habit)
                    }
                }
                .padding(.horizontal)
            }
            .padding(.vertical)
        }
        .background(Theme.secondaryBackground.ignoresSafeArea())
        .sheet(isPresented: $showingAddHabit) {
            AddHabitView()
        }
    }
}
