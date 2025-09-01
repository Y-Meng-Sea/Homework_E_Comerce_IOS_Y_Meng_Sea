import SwiftUI
import Foundation

struct HomePage: View {
    
    @State var selectedTab: Int = 0
    
    var body: some View {
        VStack(spacing: 0) {
            // profile section
            HStack {
                Image("bagboy1")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 50)
                    .cornerRadius(50)
                
                VStack(alignment: .leading){
                    Text("Hi, Meng Sea").font(.title3).bold()
                    Text("Let's go shoping").font(.caption).opacity(0.5)
                }
                
                Spacer()
                
                HStack(spacing: 20){
                    Image(systemName: "magnifyingglass").font(.title)
                    Image(systemName: "bell").font(.title)
                }
            }
            .padding(.horizontal)
            
            // tab bar
            HStack {
                Button {
                    selectedTab = 0
                } label: {
                    VStack(spacing: 4) {
                        Text("Home")
                            .foregroundColor(.black)
                            .bold()
                        Rectangle()
                            .fill(selectedTab == 0 ? Color.blue : Color.clear)
                            .frame(height: 3)
                            .cornerRadius(1)
                    }
                    .frame(maxWidth: .infinity)
                }

                Button {
                    selectedTab = 1
                } label: {
                    VStack(spacing: 4) {
                        Text("Category")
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
                Home()
            case 1:
                Category()
            default:
                EmptyView()
            }
        }
    }
}

#Preview {
    HomePage()
}
