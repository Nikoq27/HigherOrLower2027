//
//  HigherOrLowerView.swift
//  HigherOrLower
//
//  The screen the app shows when it runs.
//

import SwiftUI

struct HigherOrLowerView: View {

    // MARK: - Computed properties
    
    // MARK: - Stored properties
    
    // To keep track of the score, and other things
    @State var game: Game = Game(
        cards: [7, 3, 9, 8, 4, 2, 10, 1, 5, 11],
        position: 0,
        score: 0,
        message: "Will the next card be higher or lower?",
        statement: ""
    )
    let gameOverMessage: String = "The game is over!"
    
    
// Defines what shows up in the UI
    var body: some View {
        VStack(spacing: 20) {
            

            // The title and the score, pushed apart.
            HStack {
                Text("Higher or lower")
                    .font(.title2)
                Spacer()
                Text("Score: \(game.score)")
                    .font(.title2)
            }

            Spacer()

            // The card showing now.
            Text("\(game.cards[game.position])")
                .font(.system(size: 80))
                .foregroundStyle(Color.black)
                .frame(width: 120, height: 180)
                .background(Color.white)
                .clipShape(RoundedRectangle(cornerRadius: 16))

            // A message for the player.
            Text(game.message)
            
            Text(game.statement)
            
            Text(gameOverMessage)
                .opacity(game.cards.count - 1 != game.position ? 0 : 1)

            Spacer()

            // The two guesses, side by side.
            HStack {
                Button("Higher") {
                    
                    // Checks if they played the last card
                    reachedLastCard()
                    
                    // Add one to the score if the guess was right.
                    guessHigher()
                     
                }
                .buttonStyle(.borderedProminent)
                .disabled(game.position == game.cards.count - 1)

                Button("Lower") {
                    
                    // Checks if they played the last card
                    reachedLastCard()
                    
                    // Add one to the score if the guess was right.
                    guessLower()

                }
                .buttonStyle(.borderedProminent)
                .disabled(game.position == game.cards.count - 1)

            }

        }
        .padding()
        .frame(width: 420, height: 480)
    }
    
    // MARK: - Functions
    
    func reachedLastCard() {
        
        // Checks if they played the last card
        
        if game.cards.count - 1 == game.position {
            
            game.message = "You reached the last card!"
            
            
        }
    }

     
    // Runs when the player clicks Higher.
    func guessHigher() {
        let nextCard: Int = game.cards[game.position + 1]
        let currentCard: Int = game.cards[game.position]
        // Add one to the score if the guess was right.
        
        
        
        if nextCard > currentCard {
            
            game.score += 1
            
            game.statement = "You are right! \(nextCard) is greater than \(currentCard)"
        } else {
            
            game.statement = "You are wrong... \(nextCard) is smaller than \(currentCard)"
        }
        // Flips to the next card
        game.position += 1
    }
     
    // Runs when the player clicks Lower.
    func guessLower() {
        let nextCard: Int = game.cards[game.position + 1]
        let currentCard: Int = game.cards[game.position]
        // Add one to the score if the guess was right.

        if nextCard < currentCard {
            
            game.score += 1
            
            game.statement = "You are right! \(nextCard) is smaller than \(currentCard)"

        } else {
            
            game.statement = "You are wrong... \(nextCard) is greater than \(currentCard)"
        }
        // Flips to the next card
        game.position += 1
    }
    
    
    
}

#Preview {
    HigherOrLowerView()
}
