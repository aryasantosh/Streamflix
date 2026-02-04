//
//  CometChatView.swift
//  Streamflix
//
//  Chat View - Mock implementation until CometChat SDK supports Swift 6.2
//

import SwiftUI
import UIKit

// MARK: - Streamflix Chat View
struct StreamflixChatView: View {
    @Environment(\.dismiss) var dismiss
    @State private var messageText = ""
    @State private var messages: [ChatMessage] = [
        ChatMessage(isUser: false, text: "Hi! I'm your Streamflix assistant. I can help you find movies, get recommendations, or chat about shows. What would you like to watch today?")
    ]
    @FocusState private var isInputFocused: Bool
    
    var body: some View {
        NavigationStack {
            ZStack {
                StreamflixTheme.background
                    .ignoresSafeArea()
                
                VStack(spacing: 0) {
                    // SDK Notice Banner
                    HStack(spacing: 8) {
                        Image(systemName: "info.circle.fill")
                            .foregroundColor(.orange)
                        Text("CometChat SDK requires Xcode 16.x • Using demo chat")
                            .font(.system(size: 12))
                            .foregroundColor(.orange)
                    }
                    .padding(10)
                    .frame(maxWidth: .infinity)
                    .background(Color.orange.opacity(0.15))
                    
                    // Messages
                    ScrollViewReader { proxy in
                        ScrollView {
                            LazyVStack(spacing: 16) {
                                ForEach(messages) { message in
                                    ChatBubble(message: message)
                                        .id(message.id)
                                }
                            }
                            .padding(16)
                        }
                        .onChange(of: messages.count) { _, _ in
                            if let lastMessage = messages.last {
                                withAnimation {
                                    proxy.scrollTo(lastMessage.id, anchor: .bottom)
                                }
                            }
                        }
                    }
                    
                    // Input area
                    HStack(spacing: 12) {
                        TextField("Ask me anything...", text: $messageText)
                            .padding(14)
                            .background(StreamflixTheme.surfaceBackground)
                            .cornerRadius(25)
                            .foregroundColor(.white)
                            .focused($isInputFocused)
                        
                        Button(action: sendMessage) {
                            Image(systemName: "arrow.up.circle.fill")
                                .font(.system(size: 36))
                                .foregroundStyle(
                                    LinearGradient(
                                        colors: messageText.isEmpty ? [StreamflixTheme.textMuted, StreamflixTheme.textMuted] : [Color.purple, Color.blue],
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    )
                                )
                        }
                        .disabled(messageText.isEmpty)
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 12)
                    .background(StreamflixTheme.cardBackground)
                }
            }
            .navigationTitle("Chat")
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
    
    private func sendMessage() {
        guard !messageText.isEmpty else { return }
        
        let userMessage = ChatMessage(isUser: true, text: messageText)
        messages.append(userMessage)
        let query = messageText.lowercased()
        messageText = ""
        
        // Simulate response
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
            let response = generateResponse(for: query)
            messages.append(ChatMessage(isUser: false, text: response))
        }
    }
    
    private func generateResponse(for query: String) -> String {
        if query.contains("action") {
            return "For action movies, I recommend:\n\n🎬 The Dark Knight - A masterpiece\n🎬 John Wick - Non-stop action\n🎬 The Matrix - Sci-fi classic\n\nWant more details?"
        } else if query.contains("comedy") || query.contains("funny") {
            return "Looking for laughs?\n\n😂 Friends - Iconic sitcom\n😂 Wednesday - Dark comedy\n\nFriends is perfect for binge-watching!"
        } else if query.contains("recommend") || query.contains("watch") {
            return "Based on popular choices:\n\n⭐ Stranger Things - 97% match\n⭐ Breaking Bad - Critically acclaimed\n⭐ Dune - Epic sci-fi\n\nWhat genre interests you?"
        } else if query.contains("friends") {
            return "Friends is a classic! 📺\n\n10 seasons of six friends in Manhattan. Perfect for binge-watching.\n\n96% Match for you!"
        } else {
            return "I can help you find something great! Try:\n\n• \"Recommend something\"\n• \"Show me action movies\"\n• \"Tell me about Friends\"\n\nWhat sounds good?"
        }
    }
}

struct ChatMessage: Identifiable {
    let id = UUID()
    let isUser: Bool
    let text: String
}

struct ChatBubble: View {
    let message: ChatMessage
    
    var body: some View {
        HStack {
            if message.isUser { Spacer() }
            
            HStack(alignment: .top, spacing: 10) {
                if !message.isUser {
                    ZStack {
                        Circle()
                            .fill(LinearGradient(colors: [.purple, .blue], startPoint: .topLeading, endPoint: .bottomTrailing))
                            .frame(width: 32, height: 32)
                        Image(systemName: "sparkles")
                            .font(.system(size: 14))
                            .foregroundColor(.white)
                    }
                }
                
                Text(message.text)
                    .font(.system(size: 15))
                    .foregroundColor(.white)
                    .padding(14)
                    .background(
                        message.isUser ?
                        AnyShapeStyle(LinearGradient(colors: [.purple, .blue], startPoint: .topLeading, endPoint: .bottomTrailing)) :
                        AnyShapeStyle(StreamflixTheme.surfaceBackground)
                    )
                    .cornerRadius(18)
            }
            
            if !message.isUser { Spacer() }
        }
    }
}

#Preview {
    StreamflixChatView()
}
