import SwiftUI
import Foundation

struct SettingPage:View {
    @Environment(\.dismiss) var dismiss
    var body: some View {
        NavigationStack{
            List{
                // general setting
                Section(header: Text("General")){
                    NavigationLink{
                        Text("Edit Profile")
                    }label: {
                        Group{
                            Image(systemName: "person")
                            Text("Edit Profile")
                        }.font(.title3)
                    }
                    
                    NavigationLink{
                        Text("Change password")
                    }label: {
                        Group{
                            Image(systemName: "exclamationmark.lock")
                            Text("Change password")
                        }.font(.title3)
                    }
                    
                    NavigationLink{
                        Text("Change password")
                    }label: {
                        Group{
                            Image(systemName: "bell")
                            Text("Notification")
                        }.font(.title3)
                    }
                    
                    NavigationLink{
                        Text("Security")
                    } label: {
                        Group{
                            Image(systemName: "key.viewfinder")
                            Text("Security")
                        }
                    }
                    
                }
                
                // Account setting
                Section(header: Text("Account")){
                    NavigationLink{
                        Text("iCloud")
                    }label: {
                        Group{
                            Image(systemName: "icloud")
                            Text("iCloud")
                        }.font(.title3)
                    }
                    
                    NavigationLink{
                        Text("Security")
                    } label: {
                        Group{
                            Image(systemName: "lock")
                            Text("Password & Security")
                        }
                    }
                }
                
                // about setting
                Section(header: Text("About")){
                    NavigationLink{
                        Text("General")
                    }label: {
                        Group{
                            Image(systemName: "exclamationmark.circle")
                            Text("General")
                        }.font(.title3)
                    }
                    
                    NavigationLink{
                        Text("Software and update")
                    } label: {
                        Group{
                            Image(systemName: "arrow.up.right.circle")
                            Text("Software and Update")
                        }
                    }
                }
                
                // logout
                NavigationLink{
                    Text("Logout")
                } label: {
                    Group{
                        Image(systemName: "rectangle.portrait.and.arrow.right")
                        Text("Logout")
                    }.foregroundStyle(.red)
                }
            }.toolbar {
                ToolbarItem(placement: .principal) {
                    Text("Setting").font(.title2).bold()
                }
                ToolbarItem(placement: .topBarLeading) {
                    NavigationLink {
                        MyProfilePage()
                    } label: {
                        Button {
                            dismiss()
                        }label: {
                            Image(systemName: "arrow.left").bold()
                        }
                    }
                }
            }.navigationBarBackButtonHidden()
        }
    }
}
