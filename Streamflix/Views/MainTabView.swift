import SwiftUI

struct MainTabView: View {
    @EnvironmentObject var appState: AppState
    
    var body: some View {
        ZStack(alignment: .bottom) {
            // Content
            TabView(selection: $appState.selectedTab) {
                HomeView()
                    .tag(AppState.Tab.home)
                
                SearchView()
                    .tag(AppState.Tab.search)
                
                ComingSoonView()
                    .tag(AppState.Tab.comingSoon)
                
                DownloadsView()
                    .tag(AppState.Tab.downloads)
                
                MoreView()
                    .tag(AppState.Tab.more)
            }
            
            // Custom tab bar
            CustomTabBar(selectedTab: $appState.selectedTab)
        }
        .ignoresSafeArea(.keyboard)
    }
}

#Preview {
    MainTabView()
        .environmentObject(AppState())
}
