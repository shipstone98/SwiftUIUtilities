//
//  SudokuView+fillCells.swift
//  SwiftUIUtilities
//
//  Created by Christopher Shipstone on 02/04/2026.
//

import SwiftUI

@available(iOS 15.0.0, *)
internal extension SudokuView {
    private func fillCell(
        _ context: GraphicsContext,
        _ cellDimensions: CGFloat,
        from start: (row: Int, column: Int),
        to end: (row: Int, column: Int),
        with color: GraphicsContext.Shading
    ) {
        let rowStart = self.getStart(at: start.row, cellDimensions)
        let rowEnd = self.getStart(at: end.row, cellDimensions)
        let columnStart = self.getStart(at: start.column, cellDimensions)
        let columnEnd = self.getStart(at: end.column, cellDimensions)
        
        let rect = CGRect(
            x: columnStart,
            y: rowStart,
            width: columnEnd - columnStart,
            height: rowEnd - rowStart
        )
        
        let path = Path(rect)
        context.fill(path, with: color)
    }
    
    func fillCells(
        _ context: GraphicsContext,
        _ dimensions: CGFloat,
        _ cellDimensions: CGFloat
    ) {
        guard let (row, column) = self.selection else {
            return
        }
        
        let blockRow = row - row % 3
        let blockColumn = column - column % 3
        
        self.fillCell(
            context,
            cellDimensions,
            from: (row, 0),
            to: (row + 1, 9),
            with: self.fillNeighbor
        )
        
        self.fillCell(
            context,
            cellDimensions,
            from: (0, column),
            to: (9, column + 1),
            with: self.fillNeighbor
        )
        
        self.fillCell(
            context,
            cellDimensions,
            from: (blockRow, blockColumn),
            to: (blockRow + 3, blockColumn + 3),
            with: self.fillNeighbor
        )
        
        if let sudoku = self.sudoku {
            let value = sudoku[row, column]
            
            if value > 0 {
                for row in 0..<9 {
                    for column in 0..<9 {
                        guard sudoku[row, column] == value else {
                            continue
                        }
                        
                        self.fillCell(
                            context,
                            cellDimensions,
                            from: (row, column),
                            to: (row + 1, column + 1),
                            with: self.fillConflict
                        )
                    }
                }
            }
        }
        
        self.fillCell(
            context,
            cellDimensions,
            from: (row, column),
            to: (row + 1, column + 1),
            with: self.fillSelection
        )
    }
}
