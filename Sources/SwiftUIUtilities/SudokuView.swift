//
//  SudokuView.swift
//  SwiftUIUtilities
//
//  Created by Christopher Shipstone on 31/03/2026.
//

import SwiftUI

@available(iOS 15.0.0, *)
public struct SudokuView : View {
    public var body: some View {
        GeometryReader {
            geometry in
            Canvas {
                context, size in
                let dimensions = size.width
                let cellDimensions = (dimensions - 14 * self.borderWeight) / 9
                self.drawBorders(context, dimensions, cellDimensions)
            }
        }
        .aspectRatio(1, contentMode: .fit)
    }
    
    public let borderColor: GraphicsContext.Shading
    public let borderWeight: CGFloat
    
    public init() {
        self.borderColor = .color(.black)
        self.borderWeight = 2
    }
    
    private func drawBorders(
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
    
    private func getStart(at index: Int, _ cellDimensions: CGFloat) -> CGFloat {
        var start = self.borderWeight
        
        for i in 0..<index {
            start += self.borderWeight + cellDimensions
            
            if i % 3 != 2 {
                start += 0.5 * self.borderWeight
            }
        }
        
        return start
    }
}

@available(iOS 15.0.0, *)
#Preview {
    SudokuView()
}
