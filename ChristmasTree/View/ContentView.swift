//
//  ContentView.swift
//  ChristmasTree
//
//  Created by Gabriela Sillis on 25/12/26.
//

import SwiftUI

struct ContentView: View {
    @State private var model = TreeModel()
    
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            GeometryReader { geo in
                Triangle()
                    .fill(.green.opacity(0.35))
                    .frame(
                        width: geo.size.width * 0.8,
                        height: geo.size.height * 0.85
                    )
                    .position(
                        x: geo.size.width / 2,
                        y: geo.size.height / 2
                    )
                
                ForEach(model.bulbs) { bulb in
                    BulbView(bulb: bulb)
                        .position(
                            x: bulb.position.x * geo.size.width,
                            y: bulb.position.y * geo.size.height
                        )
                }
            }
        }
        .task {
            while !Task.isCancelled{
                try? await Task.sleep(for: .microseconds(1000))
                model.blink()
            }
        }
    }
}

#Preview {
    ContentView()
}
