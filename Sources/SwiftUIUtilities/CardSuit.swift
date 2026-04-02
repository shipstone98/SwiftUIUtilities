//
//  CardSuit.swift
//  SwiftUIUtilities
//
//  Created by Christopher Shipstone on 01/04/2026.
//

import Cards

internal extension CardSuit {
    var description: String {
        switch self {
        case .club:
            return "\u{2663}"
        case .diamond:
            return "\u{2666}"
        case .heart:
            return "\u{2665}"
        case .spade:
            return "\u{2660}"
        }
    }
}
