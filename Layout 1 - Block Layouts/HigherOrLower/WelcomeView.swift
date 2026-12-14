//
//  WelcomeView.swift
//  HigherOrLower
//
//  Challenge 1: build the screen in the picture.
//

import SwiftUI

struct WelcomeView: View {

    // MARK: - Computed properties

    var body: some View {
        VStack {

            // Build the screen here.
            Text("Higher or Lower")
                .font(.largeTitle)
                .font(.system(size: 25))
            
            Text("A card game for 1 player")
                .font(.title3)
                .font(.system(size: 13))

        }
        .frame(width: 400, height: 300)
    }
}

#Preview {
    WelcomeView()
}
