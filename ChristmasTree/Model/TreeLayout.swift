//
//  TreeLayout.swift
//  ChristmasTree
//
//  Created by Gabriela Sillis on 25/12/26.
//

import Foundation

/// Calcula a posição das lâmpadas em linhas, quanto mais embaixo mais lâmpadas

enum TreeLayout {
    static func bulbPositions(rows: Int = 6) -> [CGPoint] {
        var points: [CGPoint] = []
        
        // O triângulo ocupa 80% da largura e 85% da altura, centralizado
        // (mesmas proporções usadas na ContentView)
        let triangleTop = 0.075
        let triangleHeight = 0.85
        let triangleWidth = 0.8

        for row in 0..<rows {
            let count = row + 2 // lâmpadas por linha
            // Fração da altura do triângulo (0 = topo, 1 = base), com margem nas pontas
            let fraction = 0.2 + 0.7 * Double(row) / Double(max(rows - 1, 1))
            let y = triangleTop + triangleHeight * fraction
            // Largura do triângulo naquela altura, com margem para as lâmpadas não saírem da borda
            let width = triangleWidth * fraction * 0.8

            for i in 0..<count {
                // Distribui de -0.5 a 0.5 ao redor do centro
                let t = Double(i) / Double(count - 1) - 0.5
                let x = 0.5 + t * width
                points.append(CGPoint(x: x, y: y))
            }
        }
        return points
    }
}
