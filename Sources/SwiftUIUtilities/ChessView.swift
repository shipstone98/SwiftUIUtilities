//
//  ChessView.swift
//  SwiftUIUtilities
//
//  Created by Christopher Shipstone on 01/04/2026.
//

import SwiftUI

@available(iOS 15.0.0, *)
public struct ChessView : View {
    public var body: some View {
        GeometryReader {
            geometry in
            Canvas {
                context, size in
                let cellDimensions = size.width / 8
                self.fillCells(context, cellDimensions)
            }
        }
        .aspectRatio(1, contentMode: .fit)
    }
    
    public let fillDark: GraphicsContext.Shading
    public let fillLight: GraphicsContext.Shading
    
    public init() {
        let fillDark = Color(
            red: 150 / 255,
            green: 200 / 255,
            blue: 255 / 255
        )
        
        let fillLight = Color(
            red: 200 / 255,
            green: 230 / 255,
            blue: 255 / 255
        )
        
        self.fillDark = .color(fillDark)
        self.fillLight = .color(fillLight)
    }
    
    private func fillCell(
        _ context: GraphicsContext,
        _ cellDimensions: CGFloat,
        from start: (row: Int, column: Int),
        with color: GraphicsContext.Shading
    ) {
        let rowStart = self.getStart(at: start.row, cellDimensions)
        let columnStart = self.getStart(at: start.column, cellDimensions)
        
        let rect = CGRect(
            x: columnStart,
            y: rowStart,
            width: cellDimensions,
            height: cellDimensions
        )
        
        let path = Path(rect)
        context.fill(path, with: color)
    }
    
    private func fillCells(_ context: GraphicsContext, _ cellDimensions: CGFloat) {
        var isDark = false
        
        for row in 0..<9 {
            for column in 0..<9 {
                self.fillCell(
                    context,
                    cellDimensions,
                    from: (row, column),
                    with: isDark ? self.fillDark : self.fillLight
                )
                
                isDark.toggle()
            }
        }
    }
    
    private func getStart(at index: Int, _ cellDimensions: CGFloat) -> CGFloat {
        var start: CGFloat = 0
        
        for _ in 0..<index {
            start += cellDimensions
        }
        
        return start
    }
}

@available(iOS 15.0.0, *)
#Preview {
    ChessView()
}
