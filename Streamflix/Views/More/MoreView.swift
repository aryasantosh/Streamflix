import SwiftUI

struct MoreView: View {
    @EnvironmentObject var appState: AppState
    @State private var showSettings = false
    @State private var showHelp = false
    @State private var showPrivacy = false
    
    var body: some View {
        NavigationStack {
            ZStack {
                StreamflixTheme.background
                    .ignoresSafeArea()
                
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 20) {
                        // Profile section
                        profileSection
                        
                        // Quick actions
                        quickActionsSection
                        
                        // Menu items
                        VStack(spacing: 2) {
                            MenuRow(icon: "person.2.fill", iconColor: .blue, title: "Manage Profiles") {
                                appState.showProfileSelector = true
                            }
                            
                            MenuRow(icon: "bell.fill", iconColor: .orange, title: "Notifications") {}
                            
                            MenuRow(icon: "heart.fill", iconColor: .pink, title: "My List") {
                                appState.selectedTab = .home
                            }
                            
                            MenuRow(icon: "gearshape.fill", iconColor: .gray, title: "App Settings") {
                                showSettings = true
                            }
                        }
                        .background(StreamflixTheme.cardBackground)
                        .cornerRadius(16)
                        
                        // Support section
                        VStack(spacing: 2) {
                            MenuRow(icon: "questionmark.circle.fill", iconColor: .green, title: "Help Center") {
                                showHelp = true
                            }
                            
                            MenuRow(icon: "lock.shield.fill", iconColor: .purple, title: "Privacy") {
                                showPrivacy = true
                            }
                            
                            MenuRow(icon: "doc.text.fill", iconColor: .cyan, title: "Terms of Service") {}
                        }
                        .background(StreamflixTheme.cardBackground)
                        .cornerRadius(16)
                        
                        // Sign out
                        Button(action: { appState.logout() }) {
                            HStack(spacing: 12) {
                                Image(systemName: "rectangle.portrait.and.arrow.right")
                                    .font(.system(size: 18))
                                Text("Sign Out")
                                    .font(.system(size: 16, weight: .semibold))
                            }
                            .foregroundColor(StreamflixTheme.error)
                            .frame(maxWidth: .infinity)
                            .padding(18)
                            .background(StreamflixTheme.cardBackground)
                            .cornerRadius(16)
                        }
                        
                        // App version
                        VStack(spacing: 4) {
                            Text("Streamflix")
                                .font(.system(size: 14, weight: .semibold))
                                .foregroundColor(StreamflixTheme.textSecondary)
                            Text("Version 1.0.0 (Build 100)")
                                .font(.system(size: 12))
                                .foregroundColor(StreamflixTheme.textMuted)
                        }
                        .padding(.top, 8)
                        .padding(.bottom, 100)
                    }
                    .padding(16)
                    .padding(.top, 50)
                }
            }
            .navigationBarHidden(true)
            .sheet(isPresented: $showSettings) {
                SettingsView()
            }
            .sheet(isPresented: $showHelp) {
                HelpView()
            }
        }
    }
    
    // MARK: - Profile Section
    private var profileSection: some View {
        VStack(spacing: 20) {
            // Avatar with edit button
            ZStack(alignment: .bottomTrailing) {
                if let profile = appState.selectedProfile {
                    ProfileAvatar(profile: profile, size: 100)
                } else {
                    ZStack {
                        Circle()
                            .fill(
                                LinearGradient(
                                    colors: [StreamflixTheme.primary, StreamflixTheme.primaryDark],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                            .frame(width: 100, height: 100)
                        
                        Image(systemName: "person.fill")
                            .font(.system(size: 45))
                            .foregroundColor(.white)
                    }
                }
                
                Button(action: {}) {
                    Image(systemName: "pencil")
                        .font(.system(size: 12, weight: .bold))
                        .foregroundColor(.white)
                        .frame(width: 32, height: 32)
                        .background(StreamflixTheme.primary)
                        .clipShape(Circle())
                        .overlay(
                            Circle()
                                .stroke(StreamflixTheme.background, lineWidth: 3)
                        )
                }
                .offset(x: 5, y: 5)
            }
            
            // Name and email
            VStack(spacing: 6) {
                Text(appState.selectedProfile?.name ?? appState.currentUser?.name ?? "User")
                    .font(.system(size: 24, weight: .bold))
                    .foregroundColor(.white)
                
                Text(appState.currentUser?.email ?? "user@streamflix.com")
                    .font(.system(size: 14))
                    .foregroundColor(StreamflixTheme.textSecondary)
            }
            
            // Switch profile button
            Button(action: { appState.showProfileSelector = true }) {
                HStack(spacing: 8) {
                    Image(systemName: "arrow.left.arrow.right")
                        .font(.system(size: 14))
                    Text("Switch Profile")
                        .font(.system(size: 14, weight: .semibold))
                }
                .foregroundColor(.white)
                .padding(.horizontal, 24)
                .padding(.vertical, 12)
                .background(StreamflixTheme.surfaceBackground)
                .cornerRadius(25)
            }
        }
        .padding(24)
        .frame(maxWidth: .infinity)
        .background(StreamflixTheme.cardBackground)
        .cornerRadius(20)
    }
    
    // MARK: - Quick Actions
    private var quickActionsSection: some View {
        HStack(spacing: 12) {
            QuickActionCard(icon: "clock.arrow.circlepath", title: "History", color: .orange) {}
            QuickActionCard(icon: "arrow.down.circle.fill", title: "Downloads", color: .blue) {
                appState.selectedTab = .downloads
            }
            QuickActionCard(icon: "star.fill", title: "Rate App", color: .yellow) {}
        }
    }
}

struct QuickActionCard: View {
    let icon: String
    let title: String
    let color: Color
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: 10) {
                Image(systemName: icon)
                    .font(.system(size: 24))
                    .foregroundColor(color)
                
                Text(title)
                    .font(.system(size: 12, weight: .medium))
                    .foregroundColor(.white)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 18)
            .background(StreamflixTheme.cardBackground)
            .cornerRadius(14)
        }
    }
}

struct MenuRow: View {
    let icon: String
    var iconColor: Color = StreamflixTheme.primary
    let title: String
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 14) {
                ZStack {
                    RoundedRectangle(cornerRadius: 8)
                        .fill(iconColor.opacity(0.15))
                        .frame(width: 36, height: 36)
                    
                    Image(systemName: icon)
                        .font(.system(size: 16))
                        .foregroundColor(iconColor)
                }
                
                Text(title)
                    .font(.system(size: 16))
                    .foregroundColor(.white)
                
                Spacer()
                
                Image(systemName: "chevron.right")
                    .font(.system(size: 14))
                    .foregroundColor(StreamflixTheme.textMuted)
            }
            .padding(14)
        }
    }
}

struct SettingsView: View {
    @Environment(\.dismiss) var dismiss
    @State private var autoPlayPreviews = true
    @State private var cellularData = false
    @State private var notifications = true
    @State private var darkMode = true
    
    var body: some View {
        NavigationStack {
            ZStack {
                StreamflixTheme.background
                    .ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 20) {
                        SettingsGroup(title: "Playback") {
                            SettingsToggleRow(
                                icon: "play.rectangle.fill",
                                iconColor: .purple,
                                title: "Autoplay Previews",
                                subtitle: "Play previews while browsing",
                                isOn: $autoPlayPreviews
                            )
                        }
                        
                        SettingsGroup(title: "Data Usage") {
                            SettingsToggleRow(
                                icon: "antenna.radiowaves.left.and.right",
                                iconColor: .green,
                                title: "Cellular Data",
                                subtitle: "Stream using cellular data",
                                isOn: $cellularData
                            )
                        }
                        
                        SettingsGroup(title: "Notifications") {
                            SettingsToggleRow(
                                icon: "bell.badge.fill",
                                iconColor: .orange,
                                title: "Push Notifications",
                                subtitle: "Get notified about new releases",
                                isOn: $notifications
                            )
                        }
                        
                        SettingsGroup(title: "Appearance") {
                            SettingsToggleRow(
                                icon: "moon.fill",
                                iconColor: .indigo,
                                title: "Dark Mode",
                                subtitle: "Use dark theme",
                                isOn: $darkMode
                            )
                        }
                    }
                    .padding(16)
                }
            }
            .navigationTitle("Settings")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button(action: { dismiss() }) {
                        Image(systemName: "xmark")
                            .foregroundColor(.white)
                    }
                }
            }
            .toolbarBackground(StreamflixTheme.background, for: .navigationBar)
            .toolbarBackground(.visible, for: .navigationBar)
        }
    }
}

struct SettingsGroup<Content: View>: View {
    let title: String
    @ViewBuilder let content: Content
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(title)
                .font(.system(size: 14, weight: .semibold))
                .foregroundColor(StreamflixTheme.textMuted)
                .textCase(.uppercase)
            
            content
                .background(StreamflixTheme.cardBackground)
                .cornerRadius(14)
        }
    }
}

struct SettingsToggleRow: View {
    let icon: String
    let iconColor: Color
    let title: String
    let subtitle: String
    @Binding var isOn: Bool
    
    var body: some View {
        Toggle(isOn: $isOn) {
            HStack(spacing: 14) {
                ZStack {
                    RoundedRectangle(cornerRadius: 8)
                        .fill(iconColor.opacity(0.15))
                        .frame(width: 36, height: 36)
                    
                    Image(systemName: icon)
                        .font(.system(size: 16))
                        .foregroundColor(iconColor)
                }
                
                VStack(alignment: .leading, spacing: 2) {
                    Text(title)
                        .font(.system(size: 15))
                        .foregroundColor(.white)
                    Text(subtitle)
                        .font(.system(size: 12))
                        .foregroundColor(StreamflixTheme.textSecondary)
                }
            }
        }
        .toggleStyle(SwitchToggleStyle(tint: StreamflixTheme.primary))
        .padding(14)
    }
}

struct HelpView: View {
    @Environment(\.dismiss) var dismiss
    
    let helpItems = [
        ("rocket.fill", "Getting Started", "Learn how to use Streamflix", Color.blue),
        ("creditcard.fill", "Account & Billing", "Manage your subscription", Color.green),
        ("wrench.and.screwdriver.fill", "Troubleshooting", "Fix common issues", Color.orange),
        ("message.fill", "Contact Us", "Get in touch with support", Color.purple)
    ]
    
    var body: some View {
        NavigationStack {
            ZStack {
                StreamflixTheme.background
                    .ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 20) {
                        // Search
                        SearchBar(text: .constant(""), placeholder: "Search help topics")
                        
                        // Help topics
                        VStack(spacing: 2) {
                            ForEach(helpItems, id: \.1) { item in
                                HelpRow(icon: item.0, title: item.1, subtitle: item.2, color: item.3)
                            }
                        }
                        .background(StreamflixTheme.cardBackground)
                        .cornerRadius(14)
                        
                        // FAQ
                        VStack(alignment: .leading, spacing: 14) {
                            Text("Frequently Asked Questions")
                                .font(.system(size: 16, weight: .bold))
                                .foregroundColor(.white)
                            
                            FAQItem(question: "How do I cancel my subscription?", answer: "You can cancel your subscription anytime from your account settings. Go to More > App Settings > Subscription.")
                            FAQItem(question: "Can I download content?", answer: "Yes! You can download movies and shows to watch offline. Just tap the download icon on any title.")
                            FAQItem(question: "How many devices can I use?", answer: "You can stream on up to 4 devices simultaneously with a Premium plan.")
                        }
                        .padding(16)
                        .background(StreamflixTheme.cardBackground)
                        .cornerRadius(14)
                    }
                    .padding(16)
                }
            }
            .navigationTitle("Help Center")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button(action: { dismiss() }) {
                        Image(systemName: "xmark")
                            .foregroundColor(.white)
                    }
                }
            }
            .toolbarBackground(StreamflixTheme.background, for: .navigationBar)
            .toolbarBackground(.visible, for: .navigationBar)
        }
    }
}

struct HelpRow: View {
    let icon: String
    let title: String
    let subtitle: String
    let color: Color
    
    var body: some View {
        Button(action: {}) {
            HStack(spacing: 14) {
                ZStack {
                    RoundedRectangle(cornerRadius: 10)
                        .fill(color.opacity(0.15))
                        .frame(width: 44, height: 44)
                    
                    Image(systemName: icon)
                        .font(.system(size: 18))
                        .foregroundColor(color)
                }
                
                VStack(alignment: .leading, spacing: 2) {
                    Text(title)
                        .font(.system(size: 15, weight: .medium))
                        .foregroundColor(.white)
                    Text(subtitle)
                        .font(.system(size: 12))
                        .foregroundColor(StreamflixTheme.textSecondary)
                }
                
                Spacer()
                
                Image(systemName: "chevron.right")
                    .foregroundColor(StreamflixTheme.textMuted)
            }
            .padding(14)
        }
    }
}

struct FAQItem: View {
    let question: String
    let answer: String
    @State private var isExpanded = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Button(action: { withAnimation(.easeInOut(duration: 0.2)) { isExpanded.toggle() } }) {
                HStack {
                    Text(question)
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(.white)
                        .multilineTextAlignment(.leading)
                    
                    Spacer()
                    
                    Image(systemName: isExpanded ? "chevron.up" : "chevron.down")
                        .font(.system(size: 12))
                        .foregroundColor(StreamflixTheme.textMuted)
                }
            }
            
            if isExpanded {
                Text(answer)
                    .font(.system(size: 13))
                    .foregroundColor(StreamflixTheme.textSecondary)
                    .lineSpacing(4)
            }
            
            Divider()
                .background(StreamflixTheme.surfaceBackground)
        }
    }
}

#Preview {
    MoreView()
        .environmentObject(AppState())
}
