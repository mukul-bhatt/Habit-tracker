import SwiftUI

struct AddHabitView: View {
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var store: HabitStore
    
    @State private var title = ""
    @State private var subtitle = ""
    @State private var dailyGoal = ""
    @State private var selectedIcon = "figure.run"
    @State private var selectedColor = "2bee8c"
    
    let icons = ["figure.run", "drop.fill", "leaf.fill", "book.fill", "moon.fill", "hammer.fill", "star.fill", "bolt.fill"]
    let colors = ["2bee8c", "3498db", "2ecc71", "f1c40f", "e74c3c", "9b59b6", "34495e", "e67e22"]
    
    var body: some View {
        VStack(spacing: 0) {
            // Custom Header
            HStack {
                Button(action: { dismiss() }) {
                    Image(systemName: "xmark")
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundColor(Theme.text)
                }
                
                Spacer()
                
                Text("Create New Habit")
                    .font(.system(size: 20, weight: .bold))
                    .foregroundColor(Theme.text)
                
                Spacer()
                
                // Invisible placeholder for centering
                Image(systemName: "xmark")
                    .font(.system(size: 18))
                    .opacity(0)
            }
            .padding(.horizontal, 24)
            .padding(.vertical, 20)
            .background(Color.white)
            
            ScrollView {
                VStack(spacing: 24) {
                    // Title & Description Card
                    VStack(alignment: .leading, spacing: 20) {
                        Text("Basic Information")
                            .font(.system(size: 14, weight: .bold))
                            .foregroundColor(Theme.secondaryText)
                            .padding(.horizontal, 4)
                        
                        VStack(spacing: 16) {
                            CustomTextField(title: "Habit Title", text: $title, placeholder: "e.g. Drink Water")
                            CustomTextField(title: "Description", text: $subtitle, placeholder: "e.g. Stay hydrated all day")
                            CustomTextField(title: "Daily Goal", text: $dailyGoal, placeholder: "e.g. 2 Liters")
                        }
                    }
                    .padding(.horizontal, 24)
                    
                    // Icon & Color Card
                    VStack(alignment: .leading, spacing: 20) {
                        Text("Appearance")
                            .font(.system(size: 14, weight: .bold))
                            .foregroundColor(Theme.secondaryText)
                            .padding(.horizontal, 4)
                        
                        VStack(spacing: 24) {
                            // Icon Selector
                            VStack(alignment: .leading, spacing: 12) {
                                Text("Icon")
                                    .font(.system(size: 14, weight: .medium))
                                    .foregroundColor(Theme.text)
                                
                                ScrollView(.horizontal, showsIndicators: false) {
                                    HStack(spacing: 16) {
                                        ForEach(icons, id: \.self) { icon in
                                            IconButton(icon: icon, isSelected: selectedIcon == icon) {
                                                selectedIcon = icon
                                            }
                                        }
                                    }
                                }
                            }
                            
                            // Color Selector
                            VStack(alignment: .leading, spacing: 12) {
                                Text("Theme Color")
                                    .font(.system(size: 14, weight: .medium))
                                    .foregroundColor(Theme.text)
                                
                                ScrollView(.horizontal, showsIndicators: false) {
                                    HStack(spacing: 16) {
                                        ForEach(colors, id: \.self) { color in
                                            ColorButton(color: color, isSelected: selectedColor == color) {
                                                selectedColor = color
                                            }
                                        }
                                    }
                                }
                            }
                        }
                        .padding(20)
                        .background(Color.white)
                        .cornerRadius(16)
                        .shadow(color: Color.black.opacity(0.04), radius: 10, x: 0, y: 4)
                    }
                    .padding(.horizontal, 24)
                }
                .padding(.vertical, 24)
            }
            .background(Theme.secondaryBackground)
            
            // Bottom Action Button
            VStack {
                Button(action: saveHabit) {
                    Text("Create Habit")
                        .font(.system(size: 16, weight: .bold))
                        .foregroundColor(.black)
                        .frame(maxWidth: .infinity)
                        .frame(height: 56)
                        .background(title.isEmpty ? Color.gray.opacity(0.2) : Theme.accent)
                        .cornerRadius(16)
                }
                .disabled(title.isEmpty)
                .padding(.horizontal, 24)
                .padding(.top, 16)
                .padding(.bottom, 24)
            }
            .background(Color.white)
            .shadow(color: Color.black.opacity(0.05), radius: 10, x: 0, y: -5)
        }
    }
    
    private func saveHabit() {
        let newHabit = Habit(
            title: title,
            subtitle: subtitle,
            iconName: selectedIcon,
            colorHex: selectedColor,
            dailyGoal: dailyGoal,
            currentStreak: 0,
            bestStreak: 0,
            completionHistory: [:]
        )
        store.addHabit(newHabit)
        dismiss()
    }
}

// MARK: - Components

struct CustomTextField: View {
    let title: String
    @Binding var text: String
    let placeholder: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.system(size: 14, weight: .medium))
                .foregroundColor(Theme.text)
            
            TextField(placeholder, text: $text)
                .padding(.horizontal, 16)
                .frame(height: 52)
                .background(Color.white)
                .cornerRadius(12)
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(Color.gray.opacity(0.1), lineWidth: 1)
                )
                .shadow(color: Color.black.opacity(0.02), radius: 5, x: 0, y: 2)
        }
    }
}

struct IconButton: View {
    let icon: String
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Image(systemName: icon)
                .font(.system(size: 20))
                .foregroundColor(isSelected ? .black : Theme.secondaryText)
                .frame(width: 48, height: 48)
                .background(isSelected ? Theme.accent.opacity(0.2) : Theme.secondaryBackground)
                .clipShape(Circle())
                .overlay(
                    Circle()
                        .stroke(isSelected ? Theme.accent : Color.clear, lineWidth: 2)
                )
        }
    }
}

struct ColorButton: View {
    let color: String
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Circle()
                .fill(Color(hex: color))
                .frame(width: 38, height: 38)
                .overlay(
                    Circle()
                        .stroke(isSelected ? Color.black : Color.clear, lineWidth: 2)
                        .padding(-4)
                )
        }
        .frame(width: 48, height: 48)
    }
}
