import SwiftUI
import Foundation

struct Home: View {
    var productSlides = [
        "bannerPomotion2",
        "bannerPromotion1",
        "bannerPromotion3",
        "bannerPromotion4"]
    @State private var currentPage = 0
    let timer = Timer.publish(every: 2, on: .main, in: .common).autoconnect()
    
    let columns = [GridItem(.flexible()), GridItem(.flexible())]
    
    var body: some View {
        ScrollView{
            // -- banner slide --
            TabView(selection: $currentPage){
                ForEach(0..<productSlides.count, id: \.self) { index in
                    Image(productSlides[index])
                        .resizable()
                        .scaledToFit()
                        .cornerRadius(30)
                        .tag(index)
                        .padding(.horizontal)
                }
            }
            .tabViewStyle(.page)
            .indexViewStyle(.page(backgroundDisplayMode: .automatic))
            .onReceive(timer) { _ in
                withAnimation {
                    currentPage = (currentPage + 1) % productSlides.count
                }
            }.frame(height: 200)
            
            // -- new arrive --
            HStack{
                Text("New Arrifals")
                Spacer()
                Button{
                    print("see all")
                } label: {
                    Text("See All")
                }
            }.padding()
            
            HStack{
                // -- card product
                LazyVGrid(columns: columns) {
                    ForEach(productLists){product in
                        Card(image: product.image, title: product.title, desc: product.desc, price: product.price, isFavorite: product.isFavorite)
                    }
                }
            }
            
        }
    }
}
