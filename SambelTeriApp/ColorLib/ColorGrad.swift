//
//  ColorGrad.swift
//  SambelTeriApp
//
//  Created by Hendra Irawan on 20/04/26.
//

import SwiftUI

public var passiveGradient: LinearGradient {
    LinearGradient(
        colors: [
            Color("passiveGradientStart"),
            Color("passiveGradientEnd")
        ],
        startPoint: .top,
        endPoint: .bottom
    )
}

public var aggressiveGradient: LinearGradient {
    LinearGradient(
        colors: [
            Color("aggressiveGradientStart"),
            Color("aggressiveGradientEnd")
        ],
        startPoint: .top,
        endPoint: .bottom
    )
}

public var passAggresGradient: LinearGradient {
    LinearGradient(
        colors: [
            Color("passAggresStart"),
            Color("passAggresEnd")
        ],
        startPoint: .top,
        endPoint: .bottom
    )
}



