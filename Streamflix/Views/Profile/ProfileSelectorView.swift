import SwiftUI

struct ProfileSelectorView: View {
    @EnvironmentObject var appState: AppState
    @State private var isEditing = false
    @State private var showAddProfile = false
    @State private var selectedProfileForEdit: Profile?
    
    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    
    var body: some View {
        ZStack {
            StreamflixTheme.background
                .ignoresSafeArea()
            
            VStack(spacing: 40) {
                Spacer()
                
                // Title
                VStack(spacing: 8) {
                    Text("Who's Watching?")
                        .font(.system(size: 28, weight: .bold))
                        .foregroundColor(.white)
                    
                    if isEditing {
                        Text("Tap a profile to edit")
                            .font(.system(size: 14))
                            .foregroundColor(StreamflixTheme.textSecondary)
                    }
                }
                
                // Profiles grid
                LazyVGrid(columns: columns, spacing: 28) {
                    ForEach(appState.currentUser?.profiles ?? SampleData.profiles) { profile in
                        Button(action: {
                            if isEditing {
                                selectedProfileForEdit = profile
                            } else {
                                withAnimation(.easeInOut(duration: 0.3)) {
                                    appState.selectProfile(profile)
                                }
                            }
                        }) {
                            ProfileCard(profile: profile, isEditing: isEditing)
                        }
                    }
                    
                    // Add profile button
                    if (appState.currentUser?.profiles.count ?? SampleData.profiles.count) < 5 {
                        Button(action: { showAddProfile = true }) {
                            AddProfileCard()
                        }
                    }
                }
                .padding(.horizontal, 50)
                
                Spacer()
                
                // Edit button
                Button(action: { 
                    withAnimation(.easeInOut(duration: 0.2)) {
                        isEditing.toggle()
                    }
                }) {
                    Text(isEditing ? "Done" : "Manage Profiles")
                        .font(.system(size: 15, weight: .medium))
                        .foregroundColor(.white)
                        .padding(.horizontal, 28)
                        .padding(.vertical, 14)
                        .overlay(
                            RoundedRectangle(cornerRadius: 6)
                                .stroke(StreamflixTheme.textMuted, lineWidth: 1)
                        )
                }
                .padding(.bottom, 60)
            }
        }
        .sheet(isPresented: $showAddProfile) {
            AddProfileView()
        }
        .sheet(item: $selectedProfileForEdit) { profile in
            EditProfileView(profile: profile)
        }
    }
}

struct ProfileCard: View {
    let profile: Profile
    var isEditing: Bool = false
    
    private var avatarGradient: LinearGradient {
        let colors: [Color] = {
            switch profile.avatarColor {
            case "red": return [Color(hex: "E50914"), Color(hex: "B20710")]
            case "blue": return [Color.blue, Color.cyan]
            case "green": return [Color.green, Color.mint]
            case "purple": return [Color.purple, Color.pink]
            case "orange": return [Color.orange, Color.yellow]
            default: return [Color.gray, Color.gray.opacity(0.7)]
            }
        }()
        return LinearGradient(colors: colors, startPoint: .topLeading, endPoint: .bottomTrailing)
    }
    
    var body: some View {
        VStack(spacing: 12) {
            ZStack {
                // Avatar
                RoundedRectangle(cornerRadius: 12)
                    .fill(avatarGradient)
                    .frame(width: 100, height: 100)
                    .shadow(color: .black.opacity(0.3), radius: 8, x: 0, y: 4)
                
                if profile.isKids {
                    Image(systemName: "face.smiling.inverse")
                        .font(.system(size: 45))
                        .foregroundColor(.white)
                } else {
                    Text(String(profile.name.prefix(1)).uppercased())
                        .font(.system(size: 42, weight: .bold))
                        .foregroundColor(.white)
                }
                
                // Edit overlay
                if isEditing {
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color.black.opacity(0.6))
                        .frame(width: 100, height: 100)
                    
                    Image(systemName: "pencil")
                        .font(.system(size: 28))
                        .foregroundColor(.white)
                }
            }
            
            Text(profile.name)
                .font(.system(size: 16))
                .foregroundColor(StreamflixTheme.textSecondary)
        }
    }
}

struct AddProfileCard: View {
    var body: some View {
        VStack(spacing: 12) {
            ZStack {
                RoundedRectangle(cornerRadius: 12)
                    .stroke(StreamflixTheme.textMuted, lineWidth: 2)
                    .frame(width: 100, height: 100)
                
                Image(systemName: "plus")
                    .font(.system(size: 36))
                    .foregroundColor(StreamflixTheme.textMuted)
            }
            
            Text("Add Profile")
                .font(.system(size: 16))
                .foregroundColor(StreamflixTheme.textSecondary)
        }
    }
}

struct AddProfileView: View {
    @Environment(\.dismiss) var dismiss
    @State private var name = ""
    @State private var selectedColor = "red"
    @State private var isKids = false
    
    let colors = [
        ("red", Color(hex: "E50914")),
        ("blue", Color.blue),
        ("green", Color.green),
        ("purple", Color.purple),
        ("orange", Color.orange),
        ("yellow", Color.yellow)
    ]
    
    var body: some View {
        NavigationStack {
            ZStack {
                StreamflixTheme.background
                    .ignoresSafeArea()
                
                VStack(spacing: 32) {
                    // Preview
                    ZStack {
                        RoundedRectangle(cornerRadius: 16)
                            .fill(
                                LinearGradient(
                                    colors: [selectedColorValue, selectedColorValue.opacity(0.7)],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                            .frame(width: 120, height: 120)
                            .shadow(color: selectedColorValue.opacity(0.4), radius: 15, x: 0, y: 8)
                        
                        if isKids {
                            Image(systemName: "face.smiling.inverse")
                                .font(.system(size: 50))
                                .foregroundColor(.white)
                        } else if !name.isEmpty {
                            Text(String(name.prefix(1)).uppercased())
                                .font(.system(size: 50, weight: .bold))
                                .foregroundColor(.white)
                        } else {
                            Image(systemName: "person.fill")
                                .font(.system(size: 50))
                                .foregroundColor(.white)
                        }
                    }
                    .padding(.top, 30)
                    
                    // Name field
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Name")
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(StreamflixTheme.textSecondary)
                        
                        TextField("", text: $name)
                            .placeholder(when: name.isEmpty) {
                                Text("Profile name")
                                    .foregroundColor(StreamflixTheme.textMuted)
                            }
                            .foregroundColor(.white)
                            .padding(18)
                            .background(StreamflixTheme.surfaceBackground)
                            .cornerRadius(12)
                    }
                    .padding(.horizontal, 24)
                    
                    // Color picker
                    VStack(alignment: .leading, spacing: 14) {
                        Text("Avatar Color")
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(StreamflixTheme.textSecondary)
                        
                        HStack(spacing: 14) {
                            ForEach(colors, id: \.0) { color in
                                Button(action: { selectedColor = color.0 }) {
                                    Circle()
                                        .fill(color.1)
                                        .frame(width: 48, height: 48)
                                        .overlay(
                                            Circle()
                                                .stroke(Color.white, lineWidth: selectedColor == color.0 ? 3 : 0)
                                        )
                                        .shadow(color: color.1.opacity(0.4), radius: selectedColor == color.0 ? 8 : 0, x: 0, y: 4)
                                }
                            }
                        }
                    }
                    .padding(.horizontal, 24)
                    
                    // Kids toggle
                    Toggle(isOn: $isKids) {
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Kids Profile")
                                .font(.system(size: 16, weight: .semibold))
                                .foregroundColor(.white)
                            Text("Only show content suitable for children")
                                .font(.system(size: 13))
                                .foregroundColor(StreamflixTheme.textSecondary)
                        }
                    }
                    .toggleStyle(SwitchToggleStyle(tint: StreamflixTheme.primary))
                    .padding(.horizontal, 24)
                    
                    Spacer()
                    
                    // Save button
                    Button(action: saveProfile) {
                        Text("Save Profile")
                            .font(.system(size: 17, weight: .bold))
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 18)
                            .background(
                                LinearGradient(
                                    colors: name.isEmpty ? [StreamflixTheme.textMuted, StreamflixTheme.textMuted] : [StreamflixTheme.primary, StreamflixTheme.primaryDark],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .cornerRadius(12)
                    }
                    .disabled(name.isEmpty)
                    .padding(.horizontal, 24)
                    .padding(.bottom, 40)
                }
            }
            .navigationTitle("Add Profile")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                    .foregroundColor(.white)
                }
            }
            .toolbarBackground(StreamflixTheme.background, for: .navigationBar)
            .toolbarBackground(.visible, for: .navigationBar)
        }
    }
    
    private var selectedColorValue: Color {
        colors.first { $0.0 == selectedColor }?.1 ?? Color.red
    }
    
    private func saveProfile() {
        dismiss()
    }
}

struct EditProfileView: View {
    let profile: Profile
    @Environment(\.dismiss) var dismiss
    @State private var name: String = ""
    @State private var selectedColor: String = ""
    
    var body: some View {
        NavigationStack {
            ZStack {
                StreamflixTheme.background
                    .ignoresSafeArea()
                
                VStack {
                    Text("Edit \(profile.name)")
                        .font(.system(size: 24, weight: .bold))
                        .foregroundColor(.white)
                    
                    // Add edit form here
                }
            }
            .navigationTitle("Edit Profile")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                    .foregroundColor(.white)
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Save") {
                        dismiss()
                    }
                    .foregroundColor(StreamflixTheme.primary)
                }
            }
            .toolbarBackground(StreamflixTheme.background, for: .navigationBar)
            .toolbarBackground(.visible, for: .navigationBar)
        }
        .onAppear {
            name = profile.name
            selectedColor = profile.avatarColor
        }
    }
}

#Preview {
    ProfileSelectorView()
        .environmentObject(AppState())
}
