//
//  BackgroundGrad.swift
//  SambelTeriApp
//
//  Created by Hendra Irawan on 20/04/26.
//

import SwiftUI

public var BackgroundGradient: LinearGradient {
    LinearGradient(
        colors: [
            Color("backgroundStart"),
            Color("backgroundMiddle"),
            Color("backgroundEnd"),
//            Color(.white)
        ],
//        startPoint: .topLeading,
//        endPoint: .bottomTrailing
        startPoint: UnitPoint(x: 0, y: 0.8),
        endPoint: UnitPoint(x: 1.4, y: 0.8)
    )
}
