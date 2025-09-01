import SwiftUI
import Foundation

struct Card: View {
    @State var isLike = false
    var image: String
    var title: String
    var desc: String
    var price: Double
    var isFavorite: Bool
    
    var body: some View {
        VStack{
            Image(image)
                .resizable()
                .scaledToFill()
                .frame( width: 150 ,height: 150)
            
                .overlay(alignment: .topTrailing) {
                    Button{
                        isLike.toggle()
                    }label: {
                        Image(systemName: isLike || isFavorite ? "heart.fill" :  "heart")
                        .font(.title2)
                        .foregroundStyle(isLike || isFavorite ? .red : .white)
                        .padding(5)
                        .background(Color(.gray).opacity(0.5))
                        .cornerRadius(50).offset(x: -10 , y: 10)
                    }
                }.cornerRadius(20)
            Text(title).font(.headline).bold()
            Text(desc).font(.subheadline).opacity(0.5)
            Text(String(price)).font(.headline).bold()
        }.frame(maxWidth: .infinity).padding().multilineTextAlignment(.center)
    }
}


