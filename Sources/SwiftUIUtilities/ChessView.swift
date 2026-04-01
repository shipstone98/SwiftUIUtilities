//
//  ChessView.swift
//  SwiftUIUtilities
//
//  Created by Christopher Shipstone on 01/04/2026.
//

import Chess
import SwiftUI

@available(iOS 16.0.0, *)
public struct ChessView<Board> : View where Board : ChessBoard {
    public let board: Board?
    
    public var body: some View {
        GeometryReader {
            geometry in
            let cellDimensions = geometry.size.width / 8
            
            let gesture = GridSpatialTapGesture(getIndex: {
                self.getIndex(at: $0, cellDimensions)
            }) {
                self.selection = ($0, $1)
            }
            
            Canvas {
                context, size in
                self.fillCells(context, cellDimensions)
                self.drawPieces(context, cellDimensions)
            }
            .gesture(gesture)
        }
        .aspectRatio(1, contentMode: .fit)
    }
    
    public let fillDark: GraphicsContext.Shading
    public let fillLight: GraphicsContext.Shading
    public let fillSelection: GraphicsContext.Shading
    
    @Binding
    public var selection: (row: Int, column: Int)?
    
    public init(_ board: Board?, _ selection: Binding<(row: Int, column: Int)?>) {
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
        
        let fillSelection = Color(
            red: 200 / 255,
            green: 210 / 255,
            blue: 255 / 255
        )
        
        self.board = board
        self.fillDark = .color(fillDark)
        self.fillLight = .color(fillLight)
        self.fillSelection = .color(fillSelection)
        self._selection = selection
    }
    
    private func drawPieces(
        _ context: GraphicsContext,
        _ cellDimensions: CGFloat
    ) {
        guard let board = self.board else {
            return
        }
        
        let fontSize = cellDimensions * 0.8
        let font = Font.system(size: fontSize)
        
        for row in 0..<8 {
            for column in 0..<8 {
                guard let piece = board[row, column] else {
                    continue
                }
                
                piece.writePiece(context, cellDimensions, row, column, font)
            }
        }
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
        
        if let (row, column) = self.selection {
            self.fillCell(
                context,
                cellDimensions,
                from: (row, column),
                with: self.fillSelection
            )
        }
    }
    
    private func getIndex(at position: CGFloat, _ cellDimensions: CGFloat) -> Int {
        let max = 7
        
        for index in 0..<max {
            let start = self.getStart(at: index + 1, cellDimensions)
            
            guard start <= position else {
                return index
            }
        }
        
        return max
    }
    
    private func getStart(at index: Int, _ cellDimensions: CGFloat) -> CGFloat {
        var start: CGFloat = 0
        
        for _ in 0..<index {
            start += cellDimensions
        }
        
        return start
    }
}

@available(iOS 16.0.0, *)
#Preview {
    ChessView(ArrayChessBoard(), .constant((0, 0)))
}
