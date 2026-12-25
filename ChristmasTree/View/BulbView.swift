//
//  BulbView.swift
//  ChristmasTree
//
//  Created by Gabriela Sillis on 25/12/26.
//

import SwiftUI

struct BulbView: View {
    let bulb: Bulb
    
    var body: some View {
        Circle()
            .fill(bulb.color.color)
            .shadow(color: bulb.color.color, radius: 6)
            .frame(width: 14, height: 14)
            .animation(.easeInOut(duration: 0.3), value: bulb.color)
    }
}

#Preview {
    BulbView(bulb: Bulb(
        id: 1,
        position: CGPoint(x: 100, y: 15),
        color: .red
    ))
}
