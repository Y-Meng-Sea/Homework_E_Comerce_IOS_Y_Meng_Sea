import SwiftUI
import Foundation

struct MyOrderProducts: Identifiable{
    var id = UUID()
    var orderStatus: Bool
    var image: String
    var title: String
    var desc: String
    var price: Double
    var productColor: String
    var qty: Int
}

var orderedProducts = [
    MyOrderProducts(orderStatus: false, image: "bag", title: "Most Popular Bag", desc: "The most popular bag in EU is here", price: 500, productColor: "White", qty: 10),
    MyOrderProducts(orderStatus: false, image: "nike3", title: "Most Popular Bag", desc: "The most popular bag in EU is here", price: 100, productColor: "White", qty: 13),
    MyOrderProducts(orderStatus: false, image: "watch", title: "Start your day with watch", desc: "The most popular bag in EU is here", price: 300, productColor: "Black", qty: 5),
    MyOrderProducts(orderStatus: false, image: "bag4", title: "Most Popular Bag rank 4", desc: "The most popular bag in EU is here", price: 400, productColor: "Brown", qty: 8),
    MyOrderProducts(orderStatus: false, image: "Dior", title: "Dior life with style", desc: "The most popular bag in EU is here", price: 600, productColor: "Gray", qty: 4),
    MyOrderProducts(orderStatus: false, image: "nike2", title: "nike version 2 is here", desc: "The most popular bag in EU is here", price: 230, productColor: "Blue", qty: 6),
    MyOrderProducts(orderStatus: false, image: "bag2", title: "Most Popular Bag rank 2", desc: "The most popular bag in EU is here", price: 50, productColor: "Red", qty: 12),
    MyOrderProducts(orderStatus: false, image: "shootnikeBlack", title: "shoot nike Black", desc: "The most popular bag in EU is here", price: 27.99, productColor: "Black", qty: 20),
    MyOrderProducts(orderStatus: false, image: "bag3", title: "Most Popular Bag rank 3", desc: "The most popular bag in EU is here", price: 250, productColor: "Green", qty: 7),
    MyOrderProducts(orderStatus: false, image: "watchWoman", title: "Beautiful Watch for Woman", desc: "The most popular bag in EU is here", price: 499.99, productColor: "Pink", qty: 9),
    MyOrderProducts(orderStatus: false, image: "zaraWhite", title: "zaraWhite for me Popular Bag", desc: "The most popular bag in EU is here", price: 33.99, productColor: "White", qty: 15),
    MyOrderProducts(orderStatus: false, image: "bag", title: "Most Popular Bag", desc: "The most popular bag in EU is here", price: 500, productColor: "Black", qty: 10)
]
