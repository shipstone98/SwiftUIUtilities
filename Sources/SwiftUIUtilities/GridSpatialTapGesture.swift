//
//  GridSpatialTapGesture.swift
//  SwiftUIUtilities
//
//  Created by Christopher Shipstone on 01/04/2026.
//

import SwiftUI

@available(iOS 16.0, *)
public struct GridSpatialTapGesture : Gesture {
    public let body: _EndedGesture<SpatialTapGesture>
    
    public init(
        getIndex: @escaping (CGFloat) -> Int,
        action tapAction: @escaping (Int, Int) -> Void
    ) {
        self.body = SpatialTapGesture()
            .onEnded {
                action in
                let location = action.location
                let row = getIndex(location.y)
                let column = getIndex(location.x)
                tapAction(row, column)
            }
    }
}
