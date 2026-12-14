//
//  TopBarView.swift
//  HigherOrLower
//
//  Challenge 5: build the screen in the picture.
//

import SwiftUI

struct TopBarView: View {

    // MARK: - Computed properties

    var body: some View {
        VStack {

            // Build the screen here.
            
            HStack{
                Text("Higher or Lower")
                    .padding()
                    .font(.system(size: 16))
                
                Spacer()
                
                Text("Score: 0")
                    .padding()
                    .font(.system(size: 16))
            }
            
            Spacer()
            
            Button("New Game"){
                // Starts the New game
                
            }
            .padding()
                
        }
        .frame(width: 400, height: 300)
    }
}

#Preview {
    TopBarView()
}
