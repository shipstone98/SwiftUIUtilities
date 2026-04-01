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
    private typealias ContextCard = (
        value: Card,
        isSelected: Bool,
        isHidden: Bool,
        point: CGPoint,
        font: Font
    )
    
    private typealias Dimensions = (width: CGFloat, height: CGFloat)
    
    public var body: some View {
        GeometryReader {
            geometry in
            
            Canvas {
                context, size in
                let width = (size.width - 8 * self.padding) / 7
                let height = 3.5 * width / 2.25
                let cardDimensions: Dimensions = (width, height)
                let font = Font.system(size: width * 0.5)
                self.drawFoundations(context, size.width, cardDimensions, font)
                self.drawTableaux(context, cardDimensions, font)
                let stockCard: ContextCard?
                let wasteCard: ContextCard?
                let wasteX = 2 * self.padding + width
                
                if let card = self.game?.stock.last {
                    let stockPoint = self.getTextPoint(
                        self.padding,
                        self.padding,
                        cardDimensions
                    )
                    
                    stockCard = (
                        card,
                        self.selection == .stock,
                        false,
                        stockPoint,
                        font
                    )
                } else {
                    stockCard = nil
                }
                
                if let card = self.game?.waste.last {
                    let wastePoint = self.getTextPoint(
                        wasteX,
                        self.padding,
                        cardDimensions
                    )
                    
                    wasteCard = (
                        card,
                        self.selection == .waste,
                        false,
                        wastePoint,
                        font
                    )
                } else {
                    wasteCard = nil
                }
                
                self.drawCard(
                    context,
                    cardDimensions,
                    x: self.padding,
                    y: self.padding,
                    stockCard
                )
                
                self.drawCard(
                    context,
                    cardDimensions,
                    x: wasteX,
                    y: self.padding,
                    wasteCard
                )
            }
        }
        .aspectRatio(contentMode: .fit)
    }
    
    public let fill: GraphicsContext.Shading
    public let fillHidden: GraphicsContext.Shading
    public let fillSelection: GraphicsContext.Shading
    public let game: KlondikeGame?
    public let padding: CGFloat
    public let outline: GraphicsContext.Shading
    
    @Binding
    public var selection: Selection?
    
    public init(_ game: KlondikeGame?, _ selection: Binding<Selection?>) {
        let fillHidden = Color(
            red: 200 / 255,
            green: 230 / 255,
            blue: 255 / 255
        )
        
        let fillSelection = Color(
            red: 150 / 255,
            green: 200 / 255,
            blue: 255 / 255
        )
        
        self.fill = .color(.white)
        self.fillHidden = .color(fillHidden)
        self.fillSelection = .color(fillSelection)
        self.game = game
        self.padding = 8.0
        self.outline = .color(.blue)
        self._selection = selection
    }
    
    private func drawCard(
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
                context.fill(path, with: self.fillHidden)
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
    
    private func drawFoundations(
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
    
    private func drawTableaux(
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
                
                for tableauCard in game.tableaux[index] {
                    let point = self.getTextPoint(
                        x,
                        height,
                        cardDimensions
                    )
                    
                    let tableauCardContext = (
                        tableauCard.value,
                        self.selection == .tableau(index) && tableauCard.isShown,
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
