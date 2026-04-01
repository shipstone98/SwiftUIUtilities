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
                let font = Font.system(size: width * 0.6)
                self.drawFoundations(context, size.width, cardDimensions, font)
                self.drawTableaux(context, cardDimensions, font)
                
                let stockPoint = self.getTextPoint(
                    self.padding,
                    self.padding,
                    cardDimensions
                )
                
                self.drawCard(
                    context,
                    cardDimensions,
                    x: self.padding,
                    y: self.padding,
                    isSelected: self.selection == .stock,
                    font,
                    at: stockPoint,
                    self.game?.stock.last
                )
                
                let wasteX = 2 * self.padding + width
                
                let wastePoint = self.getTextPoint(
                    wasteX,
                    self.padding,
                    cardDimensions
                )
                
                self.drawCard(
                    context,
                    cardDimensions,
                    x: wasteX,
                    y: self.padding,
                    isSelected: self.selection == .waste,
                    font,
                    at: wastePoint,
                    self.game?.waste.last
                )
            }
        }
        .aspectRatio(contentMode: .fit)
    }
    
    public let fill: GraphicsContext.Shading
    public let fillSelection: GraphicsContext.Shading
    public let game: KlondikeGame?
    public let padding: CGFloat
    
    @Binding
    public var selection: Selection?
    
    public init(_ game: KlondikeGame?, _ selection: Binding<Selection?>) {
        let fill = Color(
            red: 200 / 255,
            green: 230 / 255,
            blue: 255 / 255
        )
        
        let fillSelection = Color(
            red: 150 / 255,
            green: 200 / 255,
            blue: 255 / 255
        )
        
        self.fill = .color(fill)
        self.fillSelection = .color(fillSelection)
        self.game = game
        self.padding = 8.0
        self._selection = selection
    }
    
    private func drawCard(
        _ context: GraphicsContext,
        _ cardDimensions: Dimensions,
        x: CGFloat,
        y: CGFloat,
        isSelected: Bool,
        _ font: Font,
        at point: CGPoint,
        _ card: Card?,
        isHidden: Bool = false
    ) {
        let rect = CGRect(
            x: x,
            y: y,
            width: cardDimensions.width,
            height: cardDimensions.height
        )
        
        let path = RoundedRectangle(cornerRadius: 8)
            .path(in: rect)
        
        if let card {
            if isHidden {
                context.fill(path, with: self.fill)
            } else {
                context.fill(
                    path,
                    with: isSelected ? self.fillSelection : self.fill
                )
                
                let text = Text("\(card.value.description)\(card.suit.description)")
                    .font(font)
                    .foregroundColor(card.suit.isRed ? .red : .black)
                
                context.draw(text, at: point)
            }
        } else {
            context.stroke(path, with: self.fill)
        }
    }
    
    private func drawFoundations(
        _ context: GraphicsContext,
        _ width: CGFloat,
        _ cardDimensions: Dimensions,
        _ font: Font
    ) {
        for suit in CardSuit.allCases {
            let start = self.getStartFoundation(
                for: suit,
                cardDimensions.width
            )
            
            let x = width - start
            let point = self.getTextPoint(x, self.padding, cardDimensions)
            
            self.drawCard(
                context,
                cardDimensions,
                x: x,
                y: self.padding,
                isSelected: self.selection == .foundation(suit),
                font,
                at: point,
                self.game?.foundations[suit]!.last
            )
        }
    }
    
    private func drawTableaux(
        _ context: GraphicsContext,
        _ cardDimensions: Dimensions,
        _ font: Font
    ) {
        let height = self.padding + cardDimensions.height * 2
        
        for index in 0..<7 {
            let start = self.getStartTableau(at: index, cardDimensions.width)
            
            let card: Card?
            let isHidden: Bool
            
            if let tableauCard = self.game?.tableaux[index].last {
                card = tableauCard.value
                isHidden = !tableauCard.isShown
            } else {
                card = nil
                isHidden = false
            }
            
            let x = start
            
            let point = self.getTextPoint(
                x,
                height,
                cardDimensions
            )
            
            self.drawCard(
                context,
                cardDimensions,
                x: x,
                y: height,
                isSelected: self.selection == .tableau(index),
                font,
                at: point,
                card,
                isHidden: isHidden
            )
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
    
    private func getTextPoint(
        _ x: CGFloat,
        _ y: CGFloat,
        _ cardDimensions: Dimensions
    ) -> CGPoint {
        .init(
            x: x + cardDimensions.width / 2,
            y: y + cardDimensions.height / 2
        )
    }
    
    @frozen
    public enum Selection : BitwiseCopyable, Codable, Hashable, Sendable {
        case stock
        case waste
        case foundation(_ suit: CardSuit)
        case tableau(_ index: Int)
    }
}

@available(iOS 15.0, *)
#Preview {
    KlondikeView(nil, .constant(.stock))
}
