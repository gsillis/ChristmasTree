//
//  TreeModel.swift
//  ChristmasTree
//
//  Created by Gabriela Sillis on 25/12/26.
//

import Observation

@Observable
final class TreeModel {
    private(set) var bulbs: [Bulb]
    private let picker: ColorPicking
    
    init(picker: ColorPicking = RandomColorPicking()) {
        self.picker = picker
        // TODO: se bulbs vai ser injeto, preciso receber o array pronto e não fazer um map nesse init
        self.bulbs = TreeLayout.bulbPositions().enumerated().map { index, point in
            Bulb(
                id: index,
                position: point,
                color: ChristmasColor.allCases.randomElement() ?? .red
            )
        }
    }
    
    // TODO: passar para uma interface
    func blink() {
        for i in bulbs.indices where Bool.random() {
            bulbs[i].color = picker.pickColor(excludent: bulbs[i].color)
        }
    }
}
