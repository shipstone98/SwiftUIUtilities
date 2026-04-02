//
//  ChessView.swift
//  SwiftUIUtilities
//
//  Created by Christopher Shipstone on 01/04/2026.
//

import Chess
import SwiftUI

@available(iOS 15.0.0, *)
public struct ChessView<Board> where Board : ChessBoard {
    public let board: Board?    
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
    
    internal func getIndex(at position: CGFloat, _ cellDimensions: CGFloat) -> Int {
        let max = 7
        
        for index in 0..<max {
            let start = self.getStart(at: index + 1, cellDimensions)
            
            guard start <= position else {
                return index
            }
        }
        
        return max
    }
    
    internal func getStart(at index: Int, _ cellDimensions: CGFloat) -> CGFloat {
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
