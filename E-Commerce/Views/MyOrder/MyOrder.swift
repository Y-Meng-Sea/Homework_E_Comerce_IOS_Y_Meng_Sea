import SwiftUI
import Foundation

struct MyOrder: View {
    let columns = [GridItem(.flexible())]
    var body: some View {
        ScrollView{
            LazyVGrid(columns: columns) {
                ForEach(orderedProducts){orderProduct in
                    OrderCard(orderStatus: false, image: orderProduct.image, title: orderProduct.title, desc: orderProduct.desc, price: orderProduct.price, productColor: orderProduct.productColor, qty: orderProduct.qty)
                }
            }
        }
    }
}

#Preview {
    MyOrder()
}
