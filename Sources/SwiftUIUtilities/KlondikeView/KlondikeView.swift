//
//  KlondikeView.swift
//  SwiftUIUtilities
//
//  Created by Christopher Shipstone on 01/04/2026.
//

import Cards
import SwiftUI

@available(iOS 15.0, *)
public struct KlondikeView {
    internal typealias ContextCard = (
        value: Card,
        isSelected: Bool,
        isHidden: Bool,
        point: CGPoint,
        font: Font
    )
    
    internal typealias Dimensions = (width: CGFloat, height: CGFloat)
    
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
    
    @frozen
    public enum Selection : BitwiseCopyable, Codable, Hashable, Sendable {
        case stock
        case waste
        case foundation(_ suit: CardSuit)
        case tableau(_ index: Int, _ row: Int?)
    }
}

@available(iOS 17.0, *)
#Preview {
    KlondikeView(nil, .constant(.stock))
}
