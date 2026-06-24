import SwiftUI

struct ContentView: View {
    @StateObject private var appState = AppState()
    @State private var selectedTab = 0
    
    var body: some View {
        TabView(selection: $selectedTab) {
            ExploreView()
                .environmentObject(appState)
                .tabItem {
                    Label("Explore", systemImage: "map.fill")
                }
                .tag(0)
            
            StreamView()
                .environmentObject(appState)
                .tabItem {
                    Label("Timeline", systemImage: "bolt.horizontal.circle.fill")
                }
                .tag(1)
            
            ProfileView()
                .environmentObject(appState)
                .tabItem {
                    Label("Profile", systemImage: "person.crop.circle.fill")
                }
                .tag(2)
        }
        .tint(.purple)
        .preferredColorScheme(.dark)
    }
}
