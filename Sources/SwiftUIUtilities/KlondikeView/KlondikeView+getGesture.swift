//
//  KlondikeView+getGesture.swift
//  SwiftUIUtilities
//
//  Created by Christopher Shipstone on 01/04/2026.
//

import Cards
import SwiftUI

@available(iOS 15.0, *)
internal extension KlondikeView {
    func getGestureFoundation(
        at point: CGPoint,
        _ width: CGFloat,
        _ cardDimensions: Dimensions
    ) -> CardSuit? {
        for suit in CardSuit.allCases {
            let start = self.getStartFoundation(
                for: suit,
                cardDimensions.width
            )
            
            let rect = CGRect(
                x: width - start,
                y: self.padding,
                width: cardDimensions.width,
                height: cardDimensions.height
            )
            
            if rect.contains(point) {
                return suit
            }
        }
        
        return nil
    }
    
    func getGestureStock(at point: CGPoint, _ cardDimensions: Dimensions) -> Bool {
        let rect = CGRect(
            x: self.padding,
            y: self.padding,
            width: cardDimensions.width,
            height: cardDimensions.height
        )
        
        return rect.contains(point)
    }
    
    func getGestureTableau(
        at point: CGPoint,
        _ cardDimensions: Dimensions,
        _ game: KlondikeGame
    ) -> (index: Int, row: Int?)? {
        let baseY = self.padding + cardDimensions.height * 2
        let offset = cardDimensions.height / 4
        
        for index in 0..<7 {
            let start = self.getStartTableau(at: index, cardDimensions.width)
            let tableau = game.tableaux[index]
            
            if tableau.isEmpty {
                let rect = CGRect(
                    x: start,
                    y: baseY,
                    width: cardDimensions.width,
                    height: cardDimensions.height
                )
                
                if rect.contains(point) {
                    return (index, nil)
                }
            } else {
                for row in tableau.indices.reversed() {
                    let y = baseY + .init(row) * offset
                    
                    let rect = CGRect(
                        x: start,
                        y: y,
                        width: cardDimensions.width,
                        height: cardDimensions.height
                    )
                    
                    if rect.contains(point) {
                        return (index, row)
                    }
                }
            }
        }
        
        return nil
    }
    
    func getGestureWaste(at point: CGPoint, _ cardDimensions: Dimensions) -> Bool {
        let rect = CGRect(
            x: 2 * self.padding + cardDimensions.width,
            y: self.padding,
            width: cardDimensions.width,
            height: cardDimensions.height
        )
        
        return rect.contains(point)
    }
}
