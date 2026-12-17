//
//  HigherOrLowerView.swift
//  HigherOrLower
//
//  The screen the app shows when it runs.
//

import SwiftUI

struct HigherOrLowerView: View {
    
    // MARK: - Stored properties
    
    // To keep track of the score, and other things
    @State var game: Game = Game(
        cards: [7, 3, 9, 8, 4, 2, 10, 1, 5, 11],
        position: 0,
        score: 0,
        message: "Will the next card be higher or lower?",
        statement: ""
    )
    
    // MARK: - Computed properties
    
    // A hint: how many cards in the deck are higher than the current one
    
    var higherHint: String {
        let higher: Int = higherCount(
            cards:game.cards,
            current: game.currentCard,
            position: game.position
        )
        return "There are \(higher) higher cards above this one!"
    }
    
    var lowerHint: String {
        let lower: Int = lowerCount(
            cards:game.cards,
            current: game.currentCard,
            position: game.position
        )
        return "There are \(lower) lower cards above this one!"
    }
    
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
            
            Text(game.message)

            // The card showing now.
            Text("\(game.cards[game.position])")
                .font(.system(size: 80))
                .foregroundStyle(Color.black)
                .frame(width: 120, height: 180)
                .background(Color.white)
                .clipShape(RoundedRectangle(cornerRadius: 16))

            // A message for the player.
            Text(game.statement)
            
            Text(higherHint)
            
            Text(lowerHint)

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
            
            game.message = "The game is over! You reached the last card!"
            
            
        }
    }

     
    // Runs when the player clicks Higher.
    func guessHigher() {
        // Add one to the score if the guess was right.
        
        if game.nextCard > game.currentCard {
            
            game.score += 1
            
            game.statement = "You are right! \(game.nextCard) is greater than \(game.currentCard)"
        } else {
            
            game.statement = "You are wrong... \(game.nextCard) is smaller than \(game.currentCard)"
        }
        // Flips to the next card
        game.position += 1
    }
     
    // Runs when the player clicks Lower.
    func guessLower() {

        // Add one to the score if the guess was right.

        if game.nextCard < game.currentCard {
            
            game.score += 1
            
            game.statement = "You are right! \(game.nextCard) is smaller than \(game.currentCard)"

        } else {
            
            game.statement = "You are wrong... \(game.nextCard) is greater than \(game.currentCard)"
        }
        // Flips to the next card
        game.position += 1
    }
    
    
    
}

#Preview {
    HigherOrLowerView()
}
