//
//  ChessPiece.swift
//  SwiftUIUtilities
//
//  Created by Christopher Shipstone on 01/04/2026.
//

import Chess
import SwiftUI

internal extension ChessPiece {
    private var description: String {
        if self.isBlack {
            switch self.value {
            case .pawn:
                return "\u{265F}"
            case .bishop:
                return "\u{265D}"
            case .knight:
                return "\u{265E}"
            case .rook:
                return "\u{265C}"
            case .queen:
                return "\u{265B}"
            case .king:
                return "\u{265A}"
            }
        } else {
            switch self.value {
            case .pawn:
                return "\u{2659}"
            case .bishop:
                return "\u{2657}"
            case .knight:
                return "\u{2658}"
            case .rook:
                return "\u{2656}"
            case .queen:
                return "\u{2655}"
            case .king:
                return "\u{2654}"
            }
        }
    }
    
    @available(iOS 15.0, *)
    func writePiece(
        _ context: GraphicsContext,
        _ cellDimensions: CGFloat,
        _ row: Int,
        _ column: Int,
        _ font: Font
    ) {
        let text = Text(self.description)
            .font(font)
        
        let rowStart = .init(row) * cellDimensions
        let columnStart = .init(column) * cellDimensions
        let offset = cellDimensions / 2
        let point = CGPoint(x: columnStart + offset, y: rowStart + offset)
        context.draw(text, at: point, anchor: .center)
    }
}
