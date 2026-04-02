//
//  KlondikeView+draw.swift
//  SwiftUIUtilities
//
//  Created by Christopher Shipstone on 01/04/2026.
//

import Cards
import SwiftUI

@available(iOS 15.0, *)
internal extension KlondikeView {
    func drawCard(
        _ context: GraphicsContext,
        _ cardDimensions: Dimensions,
        x: CGFloat,
        y: CGFloat,
        _ card: ContextCard? = nil
    ) {
        let rect = CGRect(
            x: x,
            y: y,
            width: cardDimensions.width,
            height: cardDimensions.height
        )
        
        let path = RoundedRectangle(cornerRadius: 8)
            .path(in: rect)
        
        if let (
            value,
            isSelected,
            isHidden,
            point,
            font
        ) = card {
            if isHidden {
                context.fill(
                    path,
                    with: isSelected ? self.fillSelection : self.fillHidden
                )
            } else {
                context.fill(
                    path,
                    with: isSelected ? self.fillSelection : self.fill
                )
                
                let text = Text("\(value.value.description)\(value.suit.description)")
                    .font(font)
                    .foregroundColor(value.suit.isRed ? .red : .black)
                
                context.draw(text, at: point)
            }
        }
        
        context.stroke(path, with: self.outline)
    }
    
    func drawFoundations(
        _ context: GraphicsContext,
        _ width: CGFloat,
        _ cardDimensions: Dimensions,
        _ font: Font
    ) {
        guard let game = self.game else {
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
            
            return
        }
        
        for suit in CardSuit.allCases {
            let start = self.getStartFoundation(
                for: suit,
                cardDimensions.width
            )
            
            let x = width - start
            let foundationCard: ContextCard?
            
            if let card = game.foundations[suit]!.last {
                let point = self.getTextPoint(x, self.padding, cardDimensions)
                
                foundationCard = (
                    card,
                    self.selection == .foundation(suit),
                    false,
                    point,
                    font
                )
            } else {
                foundationCard = nil
            }
            
            self.drawCard(
                context,
                cardDimensions,
                x: x,
                y: self.padding,
                foundationCard
            )
        }
    }
    
    func drawTableaux(
        _ context: GraphicsContext,
        _ cardDimensions: Dimensions,
        _ font: Font
    ) {
        let height = self.padding + cardDimensions.height * 2
        
        guard let game = self.game else {
            for index in 0..<7 {
                let start = self.getStartTableau(
                    at: index,
                    cardDimensions.width
                )
                
                self.drawCard(
                    context,
                    cardDimensions,
                    x: start,
                    y: height
                )
            }
            
            return
        }
        
        for index in 0..<7 {
            let start = self.getStartTableau(at: index, cardDimensions.width)
            
            let tableau = game.tableaux[index]
            let x = start
            
            if tableau.isEmpty {
                self.drawCard(
                    context,
                    cardDimensions,
                    x: x,
                    y: height
                )
            } else {
                var height = height
                let offset = cardDimensions.height / 4
                
                for row in tableau.indices {
                    let tableauCard = tableau[row]
                    
                    let point = self.getTextPoint(
                        x,
                        height,
                        cardDimensions
                    )
                    
                    let tableauCardContext = (
                        tableauCard.value,
                        self.selection == .tableau(index, row) && tableauCard.isShown,
                        !tableauCard.isShown,
                        point,
                        font
                    )
                    
                    self.drawCard(
                        context,
                        cardDimensions,
                        x: x,
                        y: height,
                        tableauCardContext
                    )
                    
                    height += offset
                }
            }
        }
    }
}
