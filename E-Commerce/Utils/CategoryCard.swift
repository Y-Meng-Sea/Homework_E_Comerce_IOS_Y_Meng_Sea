import SwiftUI
import Foundation

struct CategoryCard: View {
    var index: Int
    var image: String
    var title: String
    var desc: String
    var body: some View {
        HStack{
            Image(image).resizable().scaledToFill()
                .frame(maxWidth: .infinity, maxHeight: 150)
                .cornerRadius(20)
                .clipped()
                .overlay(alignment: index % 2 == 0 ? .leading : .trailing ) {
                    VStack(alignment: .leading){
                        Text(title).font(.headline).bold()
                        Text(desc).font(.subheadline)
                    }.padding(.horizontal,)
                }
        }.padding(.horizontal)
    }
}
