import SwiftUI

struct NotificationsView: View {
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var appState: AppState
    
    var body: some View {
        NavigationStack {
            ZStack {
                StreamflixTheme.background
                    .ignoresSafeArea()
                
                if appState.notifications.isEmpty {
                    EmptyStateView(
                        icon: "bell.slash",
                        title: "No Notifications",
                        message: "You're all caught up! Check back later for updates."
                    )
                } else {
                    ScrollView {
                        LazyVStack(spacing: 8) {
                            ForEach(appState.notifications) { notification in
                                NotificationRow(notification: notification)
                                    .onTapGesture {
                                        appState.markNotificationAsRead(notification)
                                    }
                            }
                        }
                        .padding(16)
                    }
                }
            }
            .navigationTitle("Notifications")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button(action: { dismiss() }) {
                        Image(systemName: "xmark")
                            .foregroundColor(.white)
                    }
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    if !appState.notifications.isEmpty {
                        Button("Mark All Read") {
                            appState.markAllNotificationsAsRead()
                        }
                        .font(.system(size: 14))
                        .foregroundColor(StreamflixTheme.primary)
                    }
                }
            }
            .toolbarBackground(StreamflixTheme.background, for: .navigationBar)
            .toolbarBackground(.visible, for: .navigationBar)
        }
    }
}

#Preview {
    NotificationsView()
        .environmentObject(AppState())
}
