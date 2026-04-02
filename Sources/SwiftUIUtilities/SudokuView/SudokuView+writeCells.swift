//
//  SudokuView+writeCells.swift
//  SwiftUIUtilities
//
//  Created by Christopher Shipstone on 02/04/2026.
//

import SwiftUI

@available(iOS 15.0.0, *)
internal extension SudokuView {
    func writeCells(
        _ context: GraphicsContext,
        _ cellDimensions: CGFloat
    ) {
        guard let sudoku = self.sudoku else {
            return
        }
        
        let fontSize = cellDimensions * 0.8
        let font = Font.system(size: fontSize)
        let fontNote = Font.system(size: fontSize / 3)
        let delta = self.borderWeight + cellDimensions / 2
        let deltaNote = self.borderWeight / 3 + cellDimensions / 6
        let noteOffset = cellDimensions / 3
        
        for row in 0..<9 {
            for column in 0..<9 {
                let value = sudoku[row, column]
                let rowStart = self.getStart(at: row, cellDimensions)
                let columnStart = self.getStart(at: column, cellDimensions)
                
                if value > 0 {
                    let color: Color
                    
                    if sudoku.isReadOnly(row, column) {
                        color = .black
                    } else if sudoku.isCorrect(row, column) {
                        color = .blue
                    } else {
                        color = .red
                    }
                    
                    let text = Text("\(value)")
                        .font(font)
                        .foregroundColor(color)
                    
                    let point = CGPoint(
                        x: columnStart + delta,
                        y: rowStart + delta
                    )
                    
                    context.draw(text, at: point)
                } else {
                    for note in sudoku.notes(row, column) {
                        let noteRow = CGFloat((note - 1) / 3)
                        let noteColumn = CGFloat((note - 1) % 3)
                        
                        let text = Text("\(note)")
                            .font(fontNote)
                            .foregroundColor(.blue)
                        
                        let point = CGPoint(
                            x: columnStart + deltaNote + noteColumn * noteOffset,
                            y: rowStart + deltaNote + noteRow * noteOffset
                        )
                        
                        context.draw(text, at: point)
                    }
                }
            }
        }
    }
}
