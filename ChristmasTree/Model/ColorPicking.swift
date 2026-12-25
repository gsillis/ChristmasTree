//
//  ColorPicking.swift
//  ChristmasTree
//
//  Created by Gabriela Sillis on 25/12/26.
//

protocol ColorPicking {
    func pickColor(excludent current: ChristmasColor) -> ChristmasColor
}

struct RandomColorPicking: ColorPicking {
    func pickColor(excludent current: ChristmasColor) -> ChristmasColor {
        let options = ChristmasColor.allCases.filter { $0 != current }
        return options.randomElement() ?? current
    }
}
