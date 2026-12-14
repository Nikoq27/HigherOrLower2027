import SwiftUI
 
struct BlocksView: View {
 
    // MARK: - Computed properties
 
    var body: some View {
        VStack {
 
            // A row: one view at each end.
            HStack {
                Text("Top left")
                Spacer()
                Text("Top right")
            }
 
            // Pushes the row up and Bottom down.
            Spacer()
 
            Text("Bottom")
 
        }
        .padding()
        .frame(width: 400, height: 300)
    }
}
 
#Preview {
    BlocksView()
}
