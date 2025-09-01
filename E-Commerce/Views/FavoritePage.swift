import Foundation
import SwiftUI

struct FavoritePage: View {
    var buttonLists = [
        "All", "Latest", "Most Popular", "Top sale", "Modern Style",
        "Most Favorite",
    ]
    let columns = [GridItem(.flexible()), GridItem(.flexible())]
    @State private var selectedButton: String = "All"

    var body: some View {
        NavigationStack{
            VStack{
                // toolbar button
                ScrollView(.horizontal) {
                    LazyHStack {
                        ForEach(buttonLists, id: \.self) { btn in
                            Button {
                                selectedButton = btn
                            } label: {
                                Text(btn)
                                    .padding(.horizontal, 20)
                                    .padding(.vertical, 5)
                                    .foregroundColor(
                                        selectedButton == btn ? .white : .gray
                                    )
                                    .background(
                                        RoundedRectangle(
                                            cornerRadius: 10,
                                            style: .continuous
                                        )
                                        .fill(
                                            selectedButton == btn
                                            ? Color.blue : Color.clear
                                        )
                                        .stroke(Color(.gray).opacity(0.2), lineWidth: 1)
                                    )
                            }
                        }
                    }
                }
                .scrollIndicators(.hidden)
                .frame(height: 50)
                .padding(.horizontal)
                
                // favorite card
                ScrollView{
                    LazyVGrid(columns: columns) {
                        ForEach(favoriteProductLists){product in
                            Card(image: product.image, title: product.title, desc: product.desc, price: product.price, isFavorite: product.isFavorite)
                        }
                    }
                }
            }.navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .principal) {
                        Text("My Favorite")
                            .font(.title2)
                            .bold()
                    }
                }
        }
    }
}

#Preview {
    FavoritePage()
}
