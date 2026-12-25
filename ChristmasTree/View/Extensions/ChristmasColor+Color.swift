//
//  ChristmasColor+Color.swift
//  ChristmasTree
//
//  Created by Gabriela Sillis on 25/12/26.
//

import SwiftUI

extension ChristmasColor {
    var color: Color {
        switch self {
        case .red:
            return .red
        case .green:
            return .green
        case .blue:
            return .blue
        case .white:
            return .white
        case .gold:
            return .yellow
        }
    }
}


