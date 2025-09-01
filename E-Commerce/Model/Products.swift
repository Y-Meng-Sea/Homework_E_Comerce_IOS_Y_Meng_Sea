import SwiftUI
import Foundation

struct Products: Identifiable{
    var id = UUID()
    var image: String
    var title: String
    var desc: String
    var price: Double
    var isFavorite: Bool
}

// product
var productLists = [
    Products(image: "bag", title: "Most Popular Bag", desc: "The most popular bag in EU is here", price: 500, isFavorite: false),
    Products(image: "nike3", title: "Most Popular Bag", desc: "The most popular bag in EU is here", price: 100, isFavorite: false),
    Products(image: "watch", title: "Start your day with watch", desc: "The most popular bag in EU is here", price: 300, isFavorite: false),
    Products(image: "bag4", title: "Most Popular Bag rank 4", desc: "The most popular bag in EU is here", price: 400, isFavorite: false),
    Products(image: "Dior", title: "Dior life with style", desc: "The most popular bag in EU is here", price: 600, isFavorite: false),
    Products(image: "nike2", title: "nike version 2 is here", desc: "The most popular bag in EU is here", price: 230, isFavorite: false),
    Products(image: "bag2", title: "Most Popular Bag rank 2", desc: "The most popular bag in EU is here", price: 50, isFavorite: false),
    Products(image: "shootnikeBlack", title: "shoot nike Black", desc: "The most popular bag in EU is here", price: 27.99, isFavorite: false),
    Products(image: "bag3", title: "Most Popular Bag rank 3", desc: "The most popular bag in EU is here", price: 250, isFavorite: false),
    Products(image: "watchWoman", title: "Beautiful Watch for Woman", desc: "The most popular bag in EU is here", price: 499.99, isFavorite: false),
    Products(image: "zaraWhite", title: "zaraWhite for me Popular Bag", desc: "The most popular bag in EU is here", price: 33.99, isFavorite: false),
    Products(image: "bag", title: "Most Popular Bag", desc: "The most popular bag in EU is here", price: 500, isFavorite: false)
]
// favorite product
var favoriteProductLists = [
    Products(image: "bag", title: "Most Popular Bag", desc: "The most popular bag in EU is here", price: 500, isFavorite: true),
    Products(image: "nike3", title: "Most Popular Bag", desc: "The most popular bag in EU is here", price: 100, isFavorite: true),
    Products(image: "watch", title: "Start your day with watch", desc: "The most popular bag in EU is here", price: 300, isFavorite: true),
    Products(image: "bag4", title: "Most Popular Bag rank 4", desc: "The most popular bag in EU is here", price: 400, isFavorite: true),
    Products(image: "Dior", title: "Dior life with style", desc: "The most popular bag in EU is here", price: 600, isFavorite: true),
    Products(image: "nike2", title: "nike version 2 is here", desc: "The most popular bag in EU is here", price: 230, isFavorite: true),
    Products(image: "bag2", title: "Most Popular Bag rank 2", desc: "The most popular bag in EU is here", price: 50, isFavorite: true),
    Products(image: "shootnikeBlack", title: "shoot nike Black", desc: "The most popular bag in EU is here", price: 27.99, isFavorite: true),
    Products(image: "bag3", title: "Most Popular Bag rank 3", desc: "The most popular bag in EU is here", price: 250, isFavorite: true),
    Products(image: "watchWoman", title: "Beautiful Watch for Woman", desc: "The most popular bag in EU is here", price: 499.99, isFavorite: true),
    Products(image: "zaraWhite", title: "zaraWhite for me Popular Bag", desc: "The most popular bag in EU is here", price: 33.99, isFavorite: true),
    Products(image: "bag", title: "Most Popular Bag", desc: "The most popular bag in EU is here", price: 500, isFavorite: true)
]
