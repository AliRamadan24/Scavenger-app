import SwiftUI

struct RatingView: View {
    @State private var rating = 0
    
    var maxStars = 5
    var body: some View
    {
        HStack
        {
            ForEach(1...maxStars, id: \.self)
            {
                index in Button(action: {
                    rating=index
                }) {
                    Image(systemName: index <= rating ? "star.fill" : "star")
                        .foregroundColor(index <= rating ? .yellow : .purple)
                        .font(.title)
                }
            }
        }
    }
}


#Preview {
    RatingView()
}



