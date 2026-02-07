import SwiftUI

struct StatisticsSnapshotView: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                Text("Statistics")
                    .font(.system(size: 28, weight: .bold))
                    .padding(.horizontal)
                
                VStack(alignment: .leading, spacing: 16) {
                    Text("Activity Heatmap")
                        .font(.system(size: 18, weight: .semibold))
                    
                    // Simple Heatmap Placeholder
                    VStack(spacing: 4) {
                        ForEach(0..<6) { _ in
                            HStack(spacing: 4) {
                                ForEach(0..<15) { column in
                                    RoundedRectangle(cornerRadius: 3)
                                        .fill(Theme.accent.opacity(Double.random(in: 0.1...1.0)))
                                        .frame(width: 16, height: 16)
                                }
                            }
                        }
                    }
                    .padding()
                    .background(Color.white)
                    .cornerRadius(Theme.cornerRadius)
                    
                    Text("Total Completed: 124 habits")
                        .font(.system(size: 14))
                        .foregroundColor(Theme.secondaryText)
                }
                .padding(.horizontal)
                
                VStack(alignment: .leading, spacing: 16) {
                    Text("Completion Distribution")
                        .font(.system(size: 18, weight: .semibold))
                    
                    VStack(alignment: .leading, spacing: 12) {
                        HStack {
                            Text("75%+")
                            Spacer()
                            Capsule()
                                .fill(Theme.accent)
                                .frame(width: 200, height: 8)
                        }
                        HStack {
                            Text("50-75%")
                            Spacer()
                            Capsule()
                                .fill(Theme.accent.opacity(0.4))
                                .frame(width: 80, height: 8)
                        }
                    }
                    .font(.system(size: 14))
                    .padding()
                    .background(Color.white)
                    .cornerRadius(Theme.cornerRadius)
                }
                .padding(.horizontal)
            }
            .padding(.vertical)
        }
        .background(Theme.secondaryBackground.ignoresSafeArea())
    }
}
