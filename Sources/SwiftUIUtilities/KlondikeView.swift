//
//  KlondikeView.swift
//  SwiftUIUtilities
//
//  Created by Christopher Shipstone on 01/04/2026.
//

import Cards
import SwiftUI

@available(iOS 15.0, *)
public struct KlondikeView : View {
    private typealias Dimensions = (width: CGFloat, height: CGFloat)
    
    public var body: some View {
        GeometryReader {
            geometry in
            
            Canvas {
                context, size in
                let width = (size.width - 8 * self.padding) / 7
                let height = 3.5 * width / 2.25
                let cardDimensions: Dimensions = (width, height)
                self.drawFoundations(context, size.width, cardDimensions)
                self.drawTableaux(context, cardDimensions)
            }
        }
        .aspectRatio(contentMode: .fit)
    }
    
    public let color: GraphicsContext.Shading
    public let padding: CGFloat
    
    public init() {
        self.color = .color(.blue)
        self.padding = 8.0
    }
    
    private func drawCard(
        _ context: GraphicsContext,
        _ cardDimensions: Dimensions,
        x: CGFloat,
        y: CGFloat
    ) {
        let rect = CGRect(
            x: x,
            y: y,
            width: cardDimensions.width,
            height: cardDimensions.height
        )
        
        let path = RoundedRectangle(cornerRadius: 8)
            .path(in: rect)
        
        context.stroke(path, with: color)
    }
    
    private func drawFoundations(
        _ context: GraphicsContext,
        _ width: CGFloat,
        _ cardDimensions: Dimensions
    ) {
        for suit in CardSuit.allCases {
            let start = self.getStartFoundation(
                for: suit,
                cardDimensions.width
            )
            
            self.drawCard(
                context,
                cardDimensions,
                x: width - start,
                y: self.padding
            )
        }
    }
    
    private func drawTableaux(
        _ context: GraphicsContext,
        _ cardDimensions: Dimensions
    ) {
        let height = self.padding * 2 + cardDimensions.height
        
        for index in 0..<7 {
            let start = self.getStartTableau(at: index, cardDimensions.width)
            self.drawCard(context, cardDimensions, x: start, y: height)
        }
    }
    
    private func getStartFoundation(for suit: CardSuit, _ width: CGFloat) -> CGFloat {
        let suits: [CardSuit: Int] = [
            .club: 4,
            .diamond: 3,
            .heart: 2,
            .spade: 1
        ]
        
        return .init(suits[suit]!) * (width + self.padding)
    }
    
    private func getStartTableau(at index: Int, _ width: CGFloat) -> CGFloat {
        var start = self.padding
        
        for _ in 0..<index {
            start += self.padding + width
        }
        
        return start
    }
}

@available(iOS 15.0, *)
#Preview {
    KlondikeView()
}
