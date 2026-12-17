//
//  Rules.swift
//  HigherOrLower
//
//  Created by Nikola Qose on 2026-12-17.
//

import Foundation

// Counts how many cards in the deck are higher than the current card
func higherCount(cards: [Int], current: Int, position: Int) -> Int {
    
    var count: Int = 0
    var index: Int = position
    
    
    // Walk the array and see how many cards are higher than the current card
    while index < cards.count {
        
        // Asks if the card being questioned is greater than the current card
        if cards[index] > current {
            
            count += 1
            
        }
        
        // Increment index so the loop will end
        index += 1
        
    }
    return count
}

func lowerCount(cards: [Int], current: Int, position: Int) -> Int {
    
    var count: Int = 0
    var index: Int = position
    
    
    // Walk the array and see how many cards are higher than the current card
    while index < cards.count {
        
        // Asks if the card being questioned is greater than the current card
        if cards[index] < current {
            
            count += 1
            
        }
        
        // Increment index so the loop will end
        index += 1
        
    }
    return count
}


