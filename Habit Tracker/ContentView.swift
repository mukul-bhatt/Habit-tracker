import SwiftUI

struct ContentView: View {
    @State private var selectedTab = 0
    
    var body: some View {
        TabView(selection: $selectedTab) {
            HabitLibraryView()
                .tabItem {
                    Label("Library", systemImage: "list.bullet")
                }
                .tag(0)
            
            MonthlyProgressView()
                .tabItem {
                    Label("Progress", systemImage: "calendar")
                }
                .tag(1)
            
            StatisticsSnapshotView()
                .tabItem {
                    Label("Stats", systemImage: "chart.bar.fill")
                }
                .tag(2)
        }
        .accentColor(Theme.accent)
    }
}
