//
//  KlondikeView+View.swift
//  SwiftUIUtilities
//
//  Created by Christopher Shipstone on 01/04/2026.
//

import SwiftUI

@available(iOS 17.0, *)
extension KlondikeView : View {
    public var body: some View {
        GeometryReader {
            geometry in
            let width = (geometry.size.width - 8 * self.padding) / 7
            let height = 3.5 * width / 2.25
            let cardDimensions: Dimensions = (width, height)
            
            let gesture = SpatialTapGesture()
                .onEnded {
                    action in
                    guard let game = self.game else {
                        self.selection = nil
                        return
                    }
                    
                    if self.getGestureStock(
                        at: action.location,
                        cardDimensions
                    ) {
                        self.selection = .stock
                    } else if self.getGestureWaste(
                        at: action.location,
                        cardDimensions
                    ) {
                        self.selection = .waste
                    } else if let suit = self.getGestureFoundation(
                        at: action.location,
                        geometry.size.width,
                        cardDimensions
                    ) {
                        self.selection = .foundation(suit)
                    } else if let (index, row) = self.getGestureTableau(
                        at: action.location,
                        cardDimensions,
                        game
                    ) {
                        self.selection = .tableau(index, row)
                    }
                }
            
            Canvas {
                context, size in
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
                        true,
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
            .gesture(gesture)
        }
    }
}
