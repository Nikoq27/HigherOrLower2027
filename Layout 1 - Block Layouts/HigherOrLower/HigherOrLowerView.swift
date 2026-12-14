//
//  HigherOrLowerView.swift
//  HigherOrLower
//
//  Challenge 6: the screen the app shows.
//

import SwiftUI

struct HigherOrLowerView: View {

    // MARK: - Computed properties

    var body: some View {
        VStack {

            // Build the screen here.
            
            HStack{
                
                Text("Higher or Lower")
                    .font(.system(size: 16))
                
                Spacer()
                
                Text("Score: 0")
                    .font(.system(size: 16))

            }
            .padding()
            
            Text("7")
                .foregroundStyle(.black)
                .font(.system(size: 80))
                .frame(width: 120,height: 180)
                .background(.white)
                .clipShape(RoundedRectangle(cornerRadius: 20))
                .padding(.top, 60)
            
            Text("Will the next card be higher or lower?")
            
            HStack{
                
                Button("Higher"){}
                    .buttonStyle(.borderedProminent)
                
                Button("Lower"){}
                    .buttonStyle(.borderedProminent)

            }
            .padding(.top, 120)

        }
        .frame(width: 420, height: 480)
    }
}

#Preview {
    HigherOrLowerView()
}
