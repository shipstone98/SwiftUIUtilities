//
//  SudokuView+drawBorders.swift
//  SwiftUIUtilities
//
//  Created by Christopher Shipstone on 02/04/2026.
//

import SwiftUI

@available(iOS 15.0.0, *)
internal extension SudokuView {
    func drawBorders(
        _ context: GraphicsContext,
        _ dimensions: CGFloat,
        _ cellDimensions: CGFloat
    ) {
        for index in 0...9 {
            let start = self.getStart(at: index, cellDimensions)
            var path = Path()
            let rowStart = CGPoint(x: 0, y: start)
            let rowEnd = CGPoint(x: dimensions, y: start)
            let columnStart = CGPoint(x: start, y: 0)
            let columnEnd = CGPoint(x: start, y: dimensions)
            path.move(to: rowStart)
            path.addLine(to: rowEnd)
            path.move(to: columnStart)
            path.addLine(to: columnEnd)
            
            context.stroke(
                path,
                with: self.borderColor,
                lineWidth: index % 3 == 0 ? self.borderWeight * 2 : self.borderWeight
            )
        }
    }
}
