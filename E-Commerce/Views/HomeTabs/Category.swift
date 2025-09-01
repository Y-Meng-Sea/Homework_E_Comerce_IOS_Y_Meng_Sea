import SwiftUI
import Foundation

struct Category: View {

    var newProducts = [
        ProductCategory(image: "jean", title: "New Arrive", desc: "205 products"),
        ProductCategory(image: "tshirt2", title: "New Arrive", desc: "205 products"),
        ProductCategory(image: "zarabag", title: "New Arrive", desc: "205 products"),
        ProductCategory(image: "nike2", title: "New Arrive", desc: "205 products"),
        ProductCategory(image: "Dior", title: "New Arrive", desc: "205 products"),
    ]
    var body: some View {
        ScrollView {
            ForEach(newProducts.indices, id: \.self) { index in
                let product = newProducts[index]
                CategoryCard(
                    index: index,
                    image: product.image,
                    title: product.title,
                    desc: product.desc
                )
            }
        }    }
}
