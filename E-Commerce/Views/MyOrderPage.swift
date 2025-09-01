import Foundation
import SwiftUI

struct MyOrderPage: View {
    @State var selectedTab = 0
    
    var body: some View {
        NavigationStack{
            VStack(spacing: 0) {
                // tab bar
                HStack {
                    Button {
                        selectedTab = 0
                    } label: {
                        VStack{
                            Text("My Order")
                                .foregroundColor(.black)
                                .bold()
                            Rectangle()
                                .fill(selectedTab == 0 ? Color.blue : Color.clear)
                                .frame(height: 3)
                                .cornerRadius(1)
                        }.frame(maxWidth: .infinity)
                    }
                    Button {
                        selectedTab = 1
                    } label: {
                        VStack{
                            Text("History")
                                .foregroundColor(.black)
                                .bold()
                            Rectangle()
                                .fill(selectedTab == 1 ? Color.blue : Color.clear)
                                .frame(height: 3)
                                .cornerRadius(1)
                        }
                        .frame(maxWidth: .infinity)
                    }
                }
                .padding()
                
                // main content
                switch selectedTab {
                case 0:
                    MyOrder()
                case 1:
                    HistoryOrder()
                default:
                    EmptyView()
                }
            }.navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .principal) {
                        Text("My Order")
                            .font(.title2)
                            .bold()
                    }
                    ToolbarItem(placement: .topBarTrailing) {
                        Image(systemName: "handbag")
                            .bold()
                    }
                }
        }
    }
}

#Preview {
    MyOrderPage()
}
