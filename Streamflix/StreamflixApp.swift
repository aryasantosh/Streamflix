//
//  StreamflixApp.swift
//  Streamflix
//
//  Created by Admin on 28/01/26.
//

import SwiftUI

@main
struct StreamflixApp: App {
    @StateObject private var appState = AppState()
    
    init() {
        // Initialize CometChat on app startup
        CometChatManager.shared.initialize { success, error in
            if success {
                print("✅ CometChat ready for use")
            } else {
                print("⚠️ CometChat not initialized - add SDK to enable chat")
            }
        }
    }
    
    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(appState)
                .preferredColorScheme(.dark)
                .onReceive(appState.$isLoggedIn) { isLoggedIn in
                    // Sync CometChat login with app login
                    if isLoggedIn, let user = appState.currentUser {
                        // Login to CometChat when user logs in
                        let uid = user.email.replacingOccurrences(of: "@", with: "-")
                            .replacingOccurrences(of: ".", with: "-")
                        CometChatManager.shared.createAndLoginUser(
                            uid: uid,
                            name: user.name
                        ) { success, _ in
                            if success {
                                print("✅ CometChat user logged in")
                            }
                        }
                    } else if !isLoggedIn {
                        // Logout from CometChat when user logs out
                        CometChatManager.shared.logout { _ in
                            print("✅ CometChat user logged out")
                        }
                    }
                }
        }
    }
}
