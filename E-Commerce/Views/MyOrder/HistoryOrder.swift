import SwiftUI
import Foundation

struct HistoryOrder: View {
    let columns = [GridItem(.flexible())]
    var body: some View {
        ScrollView{
            LazyVGrid(columns: columns) {
                ForEach(0..<5){_ in
                    OrderCard()
                }
            }
        }
    }
}
