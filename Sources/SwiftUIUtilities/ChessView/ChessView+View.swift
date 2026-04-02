//
//  ChessView+View.swift
//  SwiftUIUtilities
//
//  Created by Christopher Shipstone on 02/04/2026.
//

import SwiftUI

@available(iOS 16.0.0, *)
extension ChessView : View {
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
}

@available(iOS 15.0.0, *)
fileprivate extension ChessView {
    func drawPieces(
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
}
