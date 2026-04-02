//
//  KlondikeView+get.swift
//  SwiftUIUtilities
//
//  Created by Christopher Shipstone on 01/04/2026.
//

import Cards
import SwiftUI

@available(iOS 15.0, *)
internal extension KlondikeView {
    func getStartFoundation(for suit: CardSuit, _ width: CGFloat) -> CGFloat {
        let suits: [CardSuit: Int] = [
            .club: 4,
            .diamond: 3,
            .heart: 2,
            .spade: 1
        ]
        
        return .init(suits[suit]!) * (width + self.padding)
    }
    
    func getStartTableau(at index: Int, _ width: CGFloat) -> CGFloat {
        var start = self.padding
        
        for _ in 0..<index {
            start += self.padding + width
        }
        
        return start
    }
    
    func getTextPoint(
        _ x: CGFloat,
        _ y: CGFloat,
        _ cardDimensions: Dimensions
    ) -> CGPoint {
        .init(
            x: x + cardDimensions.width / 2,
            y: y + cardDimensions.height / 2
        )
    }
}
