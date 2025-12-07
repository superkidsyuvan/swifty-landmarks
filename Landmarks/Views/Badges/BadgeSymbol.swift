//
//  BadgeSymbol.swift
//  Landmarks
//
//  Created by Yuvan Dhanapal on 2/8/25.
//

import SwiftUI

struct BadgeSymbol: View {
    static let symbolColor: Color = Color(red: 79.0/255, green: 79.0/255, blue: 191.0/255)
    
    var body: some View {
        GeometryReader { geometry in
            Path { path in
                let width: Double = min(geometry.size.height, geometry.size.width)
                let height: Double = width * 0.75
                let spacing: Double = width * 0.03
                let middle: Double = width * 0.5
                let topWidth: Double = width * 0.226
                let topHeight: Double = height * 0.488
                
                path.addLines([
                    CGPoint(x: middle, y: spacing),
                    CGPoint(x: middle - topWidth, y: topHeight - spacing),
                    CGPoint(x: middle, y: topHeight / 2 + spacing),
                    CGPoint(x: middle + topWidth, y: topHeight - spacing),
                    CGPoint(x: middle, y: spacing)
                ])
                
                path.move(to: CGPoint(x: middle, y: topHeight / 2 - spacing))
                path.addLines([
                    CGPoint(x: middle - topWidth, y: topHeight + spacing),
                    CGPoint(x: spacing, y: height - spacing),
                    CGPoint(x: width - spacing, y: height - spacing),
                    CGPoint(x: middle + topWidth, y: topHeight + spacing),
                    CGPoint(x: middle, y: topHeight / 2 + spacing * 3)
                ])
            }
            .fill(Self.symbolColor)
        }
    }
}

#Preview {
    BadgeSymbol()
}
