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
            return "♣"
        case .diamond:
            return "♦"
        case .heart:
            return "♥"
        case .spade:
            return "♠"
        }
    }
}
