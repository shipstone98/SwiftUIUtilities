//
//  SudokuView.swift
//  SwiftUIUtilities
//
//  Created by Christopher Shipstone on 31/03/2026.
//

import Sudoku
import SwiftUI

@available(iOS 15.0.0, *)
public struct SudokuView<Sudoku> where Sudoku : SudokuPuzzle {
    public let borderColor: GraphicsContext.Shading
    public let borderWeight: CGFloat
    public let fillConflict: GraphicsContext.Shading
    public let fillNeighbor: GraphicsContext.Shading
    public let fillSelection: GraphicsContext.Shading
    
    @Binding
    public var selection: (row: Int, column: Int)?
    
    public let sudoku: Sudoku?
    
    public init(
        _ sudoku: Sudoku?,
        _ selection: Binding<(row: Int, column: Int)?>
    ) {
        let fillSelection = Color(
            red: 150 / 255,
            green: 200 / 255,
            blue: 255 / 255
        )
        
        let fillNeighbor = Color(
            red: 200 / 255,
            green: 230 / 255,
            blue: 255 / 255
        )
        
        let fillConflict = Color(
            red: 200 / 255,
            green: 210 / 255,
            blue: 255 / 255
        )
        
        self.borderColor = .color(.black)
        self.borderWeight = 2
        self.fillConflict = .color(fillConflict)
        self.fillNeighbor = .color(fillNeighbor)
        self.fillSelection = .color(fillSelection)
        self._selection = selection
        self.sudoku = sudoku
    }
    
    internal func getIndex(at position: CGFloat, _ cellDimensions: CGFloat) -> Int {
        let max = 8
        
        for index in 0..<max {
            let start = self.getStart(at: index + 1, cellDimensions)
            
            guard start <= position else {
                return index
            }
        }
        
        return max
    }
    
    internal func getStart(at index: Int, _ cellDimensions: CGFloat) -> CGFloat {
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

@available(iOS 17.0.0, *)
#Preview {
    SudokuView<ArraySudokuPuzzle>(nil, .constant((0, 0)))
}
