//
//  Game.swift
//  
//
//  Created by Nikola Qose on 2026-12-15.
//

import Foundation



struct Game {
    
    
    // MARK: -Stored properties
    
    
    //The values of the cards in the order that they are dealt
    let cards: [Int]
    
    // The index of the card that is showing right now
    var position: Int
    
    // How many guesses were right
    var score: Int
    
    // The message that is broadcasted to the players
    var message: String
    
    // Tells the player whether or not they got the guess right or wrong
    var statement: String
    
    // Gives the next card of the player
    var nextCard: Int {
                
        if position == cards.count {
            
            return 0
        } else {
            return cards[position + 1]
        }
    }
    
    // Gives the current card of the player
    var currentCard: Int {
        
        return cards[position]
    }
    
    
}
