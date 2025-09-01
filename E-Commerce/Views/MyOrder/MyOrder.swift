import SwiftUI
import Foundation

struct MyOrder: View {
    let columns = [GridItem(.flexible())]
    var body: some View {
        ScrollView{
            LazyVGrid(columns: columns) {
                ForEach(0..<4){_ in
                    OrderCard()
                }
            }
        }
    }
}

#Preview {
    MyOrder()
}
