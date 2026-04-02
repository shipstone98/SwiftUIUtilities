//
//  SudokuView+View.swift
//  SwiftUIUtilities
//
//  Created by Christopher Shipstone on 02/04/2026.
//

import Sudoku
import SwiftUI

@available(iOS 17.0.0, *)
extension SudokuView : View {
    public var body: some View {
        GeometryReader {
            geometry in
            let dimensions = geometry.size.width
            let cellDimensions = (dimensions - 14 * self.borderWeight) / 9
            
            let gesture = GridSpatialTapGesture(getIndex: {
                self.getIndex(at: $0, cellDimensions)
            }) {
                self.selection = ($0, $1)
            }
            
            Canvas {
                context, _ in
                self.fillCells(context, dimensions, cellDimensions)
                self.drawBorders(context, dimensions, cellDimensions)
                self.writeCells(context, cellDimensions)
            }
            .gesture(gesture)
        }
        .aspectRatio(1, contentMode: .fit)
    }
}
