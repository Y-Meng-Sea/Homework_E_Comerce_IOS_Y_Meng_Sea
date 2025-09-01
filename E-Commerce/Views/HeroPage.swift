import Foundation
import SwiftUI

struct HeroPage: View {
    @State private var selectedTab = 0
    
    var body: some View {
        TabView(selection: $selectedTab) {
            NavigationView {
                HomePage()
            }
            .tabItem {
                Image(systemName: "house.fill")
                Text("Home")
            }
            .tag(0)
            
            NavigationView {
                MyOrderPage()
            }
            .tabItem {
                Image(systemName: "truck.box.fill")
                Text("My Order")
            }
            .tag(1)
            
            NavigationView {
                FavoritePage()
            }
            .tabItem {
                Image(systemName: "heart.fill")
                Text("Favorite")
            }
            .tag(2)
            
            NavigationView {
                MyProfilePage()
            }
            .tabItem {
                Image(systemName: "person")
                Text("Profile")
            }
            .tag(3)
        }
    }
}

#Preview {
    HeroPage()
}
