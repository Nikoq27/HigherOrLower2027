//
//  GuessButtonsView.swift
//  HigherOrLower
//
//  Challenge 3: build the screen in the picture.
//

import SwiftUI

struct GuessButtonsView: View {

    // MARK: - Computed properties

    var body: some View {
        VStack {

            // Build the screen here.
           Text("Will the next card be higher or lower?")
            
            HStack{
                
                Button("Higher"){
                    // Says that the next card will be higher
                }
                .buttonStyle(.borderedProminent)

                
                
                Button("Lower"){
                    // Says that the next card will be lower
                }
                .buttonStyle(.borderedProminent)


            }

        }
        .frame(width: 400, height: 300)
    }
}

#Preview {
    GuessButtonsView()
}
