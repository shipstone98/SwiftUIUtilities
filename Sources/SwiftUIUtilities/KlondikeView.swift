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
                
                self.drawCard(
                    context,
                    cardDimensions,
                    x: self.padding,
                    y: self.padding,
                    isSelected: self.selection == .stock,
                    self.game?.stock.last
                )
                
                self.drawCard(
                    context,
                    cardDimensions,
                    x: 2 * self.padding + width,
                    y: self.padding,
                    isSelected: self.selection == .waste,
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
        
        if let _ = card {
            if isSelected {
                context.fill(path, with: self.fillSelection)
            } else {
                context.fill(path, with: self.fill)
            }
        } else {
            context.stroke(path, with: self.fill)
        }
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
                y: self.padding,
                isSelected: self.selection == .foundation(suit),
                self.game?.foundations[suit]!.last
            )
        }
    }
    
    private func drawTableaux(
        _ context: GraphicsContext,
        _ cardDimensions: Dimensions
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
            
            self.drawCard(
                context,
                cardDimensions,
                x: start,
                y: height,
                isSelected: self.selection == .tableau(index),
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
