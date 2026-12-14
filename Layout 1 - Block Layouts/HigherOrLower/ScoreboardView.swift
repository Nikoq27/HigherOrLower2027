//
//  ScoreboardView.swift
//  HigherOrLower
//
//  Challenge 4: build the screen in the picture.
//

import SwiftUI

struct ScoreboardView: View {

    // MARK: - Computed properties

    var body: some View {
        

            // Build the screen here.
            HStack{
                                
                VStack {
                    Text("Score")
                        .foregroundStyle(.white)
                    
                    Text("0")
                        .font(.largeTitle)
                    
                }
                .padding(.trailing, 20)
                

                
                VStack{
                    Text("Cards left")
                        .foregroundStyle(.white)
                    
                    Text("9")
                        .font(.largeTitle)
                }
                .padding(.leading, 20)

        }
        .frame(width: 400, height: 300)
    }
}

#Preview {
    ScoreboardView()
}
