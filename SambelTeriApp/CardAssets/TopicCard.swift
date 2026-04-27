//
//  TopicCard.swift
//  SambelTeriApp
//
//  Created by Hendra Irawan on 21/04/26.
//

import SwiftUI

struct TopicCardExpand<Content: View>: View {
    let content: Content

    init(
        @ViewBuilder content: () -> Content
    ) {
        self.content = content()
    }

    var body: some View {
        VStack {
            content
        }
        .padding(10)
        .frame(width: 344, height: 195)
        .background(TopicGradient1)
        .clipShape(RoundedRectangle(cornerRadius: 32))
        .shadow(color: .black.opacity(0.12), radius: 12, x: 0, y: 6)
        .padding(.horizontal, 24)
    }
}

struct TopicCardCollapse<Content: View>: View {
    let gradient: LinearGradient
    let content: Content

    init(
        gradient: LinearGradient = TopicGradient1,
        @ViewBuilder content: () -> Content
    ) {
        self.gradient = gradient
        self.content = content()
    }

    var body: some View {
        VStack {
            content
        }
        .padding(10)
        .frame(width: 344, height: 92)
        .background(gradient)
        .clipShape(RoundedRectangle(cornerRadius: 32))
        .shadow(color: .black.opacity(0.12), radius: 12, x: 0, y: 6)
        .padding(.horizontal, 24)
    }
}
