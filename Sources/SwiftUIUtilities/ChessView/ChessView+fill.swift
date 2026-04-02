//
//  ChessView+fill.swift
//  SwiftUIUtilities
//
//  Created by Christopher Shipstone on 02/04/2026.
//

import SwiftUI

@available(iOS 15.0.0, *)
internal extension ChessView {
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
    
    func fillCells(_ context: GraphicsContext, _ cellDimensions: CGFloat) {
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
        
        if let (row, column) = self.selection {
            self.fillCell(
                context,
                cellDimensions,
                from: (row, column),
                with: self.fillSelection
            )
        }
    }
}
