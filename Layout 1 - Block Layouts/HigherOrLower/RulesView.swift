//
//  RulesView.swift
//  HigherOrLower
//
//  Extension: build the screen in the picture.
//

import SwiftUI

struct RulesView: View {

    // MARK: - Computed properties

    var body: some View {
        VStack(alignment: .leading, spacing: 12){

            // Build the screen here.
            Text("How to play")
                .font(.largeTitle)
            
            Text("1. One card is face up")
                .fontWeight(.semibold)
            
            Text("2. Guess: Is the next card higher or lower?")
                .fontWeight(.semibold)
            
            Text("3. A right guess scores a point")
                .fontWeight(.semibold)
            
            Text("4. The game ends at the last card")
                .fontWeight(.semibold)

        }
        .frame(width: 400, height: 300)
    }
}

#Preview {
    RulesView()
}
