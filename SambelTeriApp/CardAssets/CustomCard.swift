//
//  CustomCard.swift
//  SambelTeriApp
//
//  Created by Hendra Irawan on 20/04/26.
//

import SwiftUI

struct CharacterCard<Content: View>: View {
    let content: Content
    let style: AnyShapeStyle

    init(
        style: some ShapeStyle = .ultraThinMaterial,
        @ViewBuilder content: () -> Content) {
        self.style = AnyShapeStyle(style)
        self.content = content()
    }

    var body: some View {
        VStack {
            content
        }
        .padding(20)
        .frame(width: 246, height: 266)
        .background(style)
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .shadow(color: .black.opacity(0.12), radius: 12, x: 0, y: 6)
        .padding(.horizontal, 24)
    }
}
