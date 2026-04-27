//
//  TabBar.swift
//  SambelTeriApp
//
//  Created by Hendra Irawan on 21/04/26.
//

import SwiftUI

struct TabBar: View {
    @State private var selectedTab = 0

    var body: some View {
        TabView(selection: $selectedTab) {
            NavigationStack {
                TopicView()
            }
            .tabItem {
                Label("Topics", systemImage: "book.pages.fill")
            }
            .tag(0)

            NavigationStack {
                FeedbackFormView()
            }
            .tabItem {
                Label("Feedback", systemImage: "bubble.left.and.text.bubble.right")
            }
            .tag(1)

            NavigationStack {
                Text("Profile View")
                    .font(.title3.weight(.semibold))
            }
            .tabItem {
                Label("Profile", systemImage: "person.fill")
            }
            .tag(2)
        }
//        .overlay(alignment: .bottomTrailing) {
//            searchIcon
//                .padding(.trailing, 20)
//                .padding(.bottom, 56)
//        }
    }
}


// Custom BlurView to apply liquid glass effect
struct BlurView: UIViewRepresentable {
    var style: UIBlurEffect.Style
    
    func makeUIView(context: Context) -> UIVisualEffectView {
        return UIVisualEffectView(effect: UIBlurEffect(style: style))
    }
    
    func updateUIView(_ uiView: UIVisualEffectView, context: Context) {
        uiView.effect = UIBlurEffect(style: style)
    }
}


private var searchIcon : some View {
    Button {
        // Add search action here when the search view is ready.
    } label: {
        Image(systemName: "magnifyingglass")
            .font(.system(size: 32, weight: .medium))
            .foregroundStyle(.black)
            .frame(width: 64, height: 64)
            .background(.ultraThinMaterial, in: Circle())
            .overlay {
                Circle()
                    .stroke(Color.white.opacity(0.9), lineWidth: 1)
            }
            .shadow(color: .black.opacity(0.14), radius: 24, x: 0, y: 12)
    }
    .buttonStyle(.plain)
    .accessibilityLabel("Search")
}
    

//#Preview {
//    TabBar()
//}
