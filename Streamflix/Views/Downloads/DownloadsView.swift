import SwiftUI

struct DownloadsView: View {
    @EnvironmentObject var appState: AppState
    @State private var showSmartDownloads = false
    
    var body: some View {
        NavigationStack {
            ZStack {
                StreamflixTheme.background
                    .ignoresSafeArea()
                
                VStack(spacing: 0) {
                    // Header
                    HStack {
                        Text("Downloads")
                            .font(.system(size: 28, weight: .bold))
                            .foregroundColor(.white)
                        
                        Spacer()
                        
                        Button(action: { showSmartDownloads = true }) {
                            Image(systemName: "gearshape")
                                .font(.system(size: 22))
                                .foregroundColor(.white)
                        }
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 60)
                    .padding(.bottom, 20)
                    
                    if appState.downloads.isEmpty {
                        // Empty state
                        Spacer()
                        
                        VStack(spacing: 24) {
                            // Animated download icon
                            ZStack {
                                Circle()
                                    .stroke(
                                        LinearGradient(
                                            colors: [StreamflixTheme.primary, StreamflixTheme.primary.opacity(0.3)],
                                            startPoint: .top,
                                            endPoint: .bottom
                                        ),
                                        lineWidth: 4
                                    )
                                    .frame(width: 140, height: 140)
                                
                                Circle()
                                    .fill(StreamflixTheme.primary.opacity(0.1))
                                    .frame(width: 120, height: 120)
                                
                                Image(systemName: "arrow.down.circle")
                                    .font(.system(size: 60))
                                    .foregroundColor(StreamflixTheme.primary)
                            }
                            
                            VStack(spacing: 10) {
                                Text("No Downloads Yet")
                                    .font(.system(size: 22, weight: .bold))
                                    .foregroundColor(.white)
                                
                                Text("Movies and shows you download will appear here so you can watch them offline.")
                                    .font(.system(size: 14))
                                    .foregroundColor(StreamflixTheme.textSecondary)
                                    .multilineTextAlignment(.center)
                                    .padding(.horizontal, 40)
                            }
                            
                            Button(action: { appState.selectedTab = .search }) {
                                Text("Find Something to Download")
                            }
                            .buttonStyle(PrimaryButtonStyle(isFullWidth: false))
                            .padding(.top, 8)
                        }
                        
                        Spacer()
                    } else {
                        // Downloads list
                        ScrollView(showsIndicators: false) {
                            VStack(spacing: 16) {
                                // Storage info
                                StorageInfoView(usedGB: Double(appState.downloads.count) * 1.2)
                                
                                // Smart Downloads banner
                                SmartDownloadsBanner()
                                
                                // Downloads
                                ForEach(appState.downloads) { movie in
                                    DownloadRow(movie: movie) {
                                        withAnimation {
                                            appState.removeDownload(movie)
                                        }
                                    }
                                }
                            }
                            .padding(.horizontal, 16)
                            .padding(.bottom, 100)
                        }
                    }
                }
            }
            .navigationBarHidden(true)
            .sheet(isPresented: $showSmartDownloads) {
                SmartDownloadsView()
            }
        }
    }
}

struct StorageInfoView: View {
    var usedGB: Double = 2.4
    var totalGB: Double = 64.0
    
    var body: some View {
        VStack(spacing: 14) {
            HStack {
                HStack(spacing: 8) {
                    Image(systemName: "internaldrive")
                        .foregroundColor(StreamflixTheme.primary)
                    Text("Storage Used")
                        .font(.system(size: 15, weight: .semibold))
                        .foregroundColor(.white)
                }
                
                Spacer()
                
                Text(String(format: "%.1f GB of %.0f GB", usedGB, totalGB))
                    .font(.system(size: 13))
                    .foregroundColor(StreamflixTheme.textSecondary)
            }
            
            // Progress bar
            GeometryReader { geometry in
                ZStack(alignment: .leading) {
                    RoundedRectangle(cornerRadius: 4)
                        .fill(StreamflixTheme.surfaceBackground)
                        .frame(height: 8)
                    
                    RoundedRectangle(cornerRadius: 4)
                        .fill(
                            LinearGradient(
                                colors: [StreamflixTheme.primary, StreamflixTheme.primary.opacity(0.7)],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .frame(width: geometry.size.width * (usedGB / totalGB), height: 8)
                }
            }
            .frame(height: 8)
        }
        .padding(16)
        .background(StreamflixTheme.cardBackground)
        .cornerRadius(12)
    }
}

struct SmartDownloadsBanner: View {
    var body: some View {
        HStack(spacing: 14) {
            ZStack {
                Circle()
                    .fill(StreamflixTheme.primary.opacity(0.2))
                    .frame(width: 44, height: 44)
                
                Image(systemName: "sparkles")
                    .font(.system(size: 20))
                    .foregroundColor(StreamflixTheme.primary)
            }
            
            VStack(alignment: .leading, spacing: 2) {
                Text("Smart Downloads")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(.white)
                
                Text("ON")
                    .font(.system(size: 12, weight: .bold))
                    .foregroundColor(StreamflixTheme.success)
            }
            
            Spacer()
            
            Image(systemName: "chevron.right")
                .foregroundColor(StreamflixTheme.textMuted)
        }
        .padding(14)
        .background(StreamflixTheme.cardBackground)
        .cornerRadius(12)
    }
}

struct SmartDownloadsView: View {
    @Environment(\.dismiss) var dismiss
    @State private var smartDownloadsEnabled = true
    @State private var downloadOverWifi = true
    @State private var videoQuality = "Standard"
    
    let qualities = ["Standard", "High", "Higher"]
    
    var body: some View {
        NavigationStack {
            ZStack {
                StreamflixTheme.background
                    .ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 20) {
                        // Smart Downloads
                        SettingsSection(title: "Smart Downloads") {
                            SettingsToggle(
                                icon: "sparkles",
                                iconColor: StreamflixTheme.primary,
                                title: "Smart Downloads",
                                subtitle: "Automatically download the next episode and delete watched episodes",
                                isOn: $smartDownloadsEnabled
                            )
                        }
                        
                        // Download Settings
                        SettingsSection(title: "Download Settings") {
                            VStack(spacing: 0) {
                                SettingsToggle(
                                    icon: "wifi",
                                    iconColor: .blue,
                                    title: "Wi-Fi Only",
                                    subtitle: "Only download when connected to Wi-Fi",
                                    isOn: $downloadOverWifi
                                )
                                
                                Divider()
                                    .background(StreamflixTheme.surfaceBackground)
                                    .padding(.horizontal, 16)
                                
                                // Video Quality
                                HStack {
                                    HStack(spacing: 12) {
                                        Image(systemName: "film")
                                            .font(.system(size: 18))
                                            .foregroundColor(.purple)
                                            .frame(width: 32)
                                        
                                        VStack(alignment: .leading, spacing: 2) {
                                            Text("Video Quality")
                                                .font(.system(size: 15))
                                                .foregroundColor(.white)
                                            Text("Higher quality uses more storage")
                                                .font(.system(size: 12))
                                                .foregroundColor(StreamflixTheme.textSecondary)
                                        }
                                    }
                                    
                                    Spacer()
                                    
                                    Menu {
                                        ForEach(qualities, id: \.self) { quality in
                                            Button(quality) {
                                                videoQuality = quality
                                            }
                                        }
                                    } label: {
                                        HStack(spacing: 4) {
                                            Text(videoQuality)
                                                .font(.system(size: 14))
                                            Image(systemName: "chevron.down")
                                                .font(.system(size: 12))
                                        }
                                        .foregroundColor(StreamflixTheme.primary)
                                    }
                                }
                                .padding(16)
                            }
                        }
                        
                        // Delete all downloads
                        Button(action: {}) {
                            HStack(spacing: 12) {
                                Image(systemName: "trash")
                                    .font(.system(size: 18))
                                Text("Delete All Downloads")
                                    .font(.system(size: 16, weight: .medium))
                            }
                            .foregroundColor(StreamflixTheme.error)
                            .frame(maxWidth: .infinity)
                            .padding(16)
                            .background(StreamflixTheme.cardBackground)
                            .cornerRadius(12)
                        }
                    }
                    .padding(16)
                }
            }
            .navigationTitle("Download Settings")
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

struct SettingsSection<Content: View>: View {
    let title: String
    @ViewBuilder let content: Content
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(title)
                .font(.system(size: 16, weight: .bold))
                .foregroundColor(.white)
            
            content
                .background(StreamflixTheme.cardBackground)
                .cornerRadius(12)
        }
    }
}

struct SettingsToggle: View {
    let icon: String
    let iconColor: Color
    let title: String
    let subtitle: String
    @Binding var isOn: Bool
    
    var body: some View {
        Toggle(isOn: $isOn) {
            HStack(spacing: 12) {
                Image(systemName: icon)
                    .font(.system(size: 18))
                    .foregroundColor(iconColor)
                    .frame(width: 32)
                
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
        .padding(16)
    }
}

#Preview {
    DownloadsView()
        .environmentObject(AppState())
}
