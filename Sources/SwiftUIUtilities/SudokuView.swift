//
//  SudokuView.swift
//  SwiftUIUtilities
//
//  Created by Christopher Shipstone on 31/03/2026.
//

import Sudoku
import SwiftUI

@available(iOS 17.0.0, *)
public struct SudokuView<Sudoku> : View where Sudoku : SudokuPuzzle {
    public var body: some View {
        GeometryReader {
            geometry in
            let gesture = SpatialTapGesture()
                .onEnded {
                    action in
                    let dimensions = geometry.size.width
                    let cellDimensions = (dimensions - 14 * self.borderWeight) / 9
                    let location = action.location
                    let row = self.getIndex(at: location.y, cellDimensions)
                    let column = self.getIndex(at: location.x, cellDimensions)
                    self.selection = (row, column)
                }
            
            Canvas {
                context, size in
                let dimensions = size.width
                let cellDimensions = (dimensions - 14 * self.borderWeight) / 9
                self.fillCells(context, dimensions, cellDimensions)
                self.drawBorders(context, dimensions, cellDimensions)
                self.writeCells(context, cellDimensions)
            }
            .gesture(gesture)
        }
        .aspectRatio(1, contentMode: .fit)
    }
    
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
    
    private func fillCells(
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
    
    private func getIndex(at position: CGFloat, _ cellDimensions: CGFloat) -> Int {
        let max = 8
        
        for index in 0..<max {
            let start = self.getStart(at: index + 1, cellDimensions)
            
            guard start <= position else {
                return index
            }
        }
        
        return max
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
    
    private func writeCells(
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

@available(iOS 17.0.0, *)
#Preview {
    SudokuView<ArraySudokuPuzzle>(nil, .constant((0, 0)))
}
