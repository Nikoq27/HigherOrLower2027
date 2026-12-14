//
//  CardFaceView.swift
//  HigherOrLower
//
//  Challenge 2: build the screen in the picture.
//

import SwiftUI

struct CardFaceView: View {

    // MARK: - Computed properties

    var body: some View {
        VStack {

            // Build the screen here.
            RoundedRectangle(cornerRadius: 20)
                .frame(width: 120, height: 180)
                .clipShape(RoundedRectangle(cornerRadius: 16))
                .overlay {
                    Text("7")
                        .foregroundStyle(.black)
                        .font(.system(size: 80))
                        .font(.largeTitle)

                }
            
            
            Text("The card showing now")
//                .padding(.top)

        }
        .frame(width: 400, height: 300)
    }
}

#Preview {
    CardFaceView()
}
