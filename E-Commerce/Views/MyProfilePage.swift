import Foundation
import SwiftUI

struct MyProfilePage: View {
    @State var profileName: String = ""
    @State var profileEmail: String = ""

    var body: some View {
        NavigationStack {
            VStack {
                // profile image
                Image("bagboy1")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 100)
                    .clipShape(Circle())
                        .overlay(
                            Circle()
                                .stroke(
                                    LinearGradient(
                                        colors: [.red, .pink, .purple, .blue, .orange],
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    ),
                                    lineWidth: 3
                                )
                        )
                    
                // login credential
                VStack(alignment: .leading) {
                    InputField(
                        inputTitle: "Username",
                        inputIcon: "person",
                        inputPlacHolder: "Meng Sea",
                        isPwd: false,
                        isEmail: false,
                        inputState: $profileName
                    ).disabled(true)

                    InputField(
                        inputTitle: "Email or Phone Number",
                        inputIcon: "envelope",
                        inputPlacHolder: "ymengsea@gmail.com",
                        isPwd: false,
                        isEmail: true,
                        inputState: $profileEmail
                    ).disabled(true)

                    Text("Account Linked With").font(.title2).bold()

                    CustomBtn(
                        title: "Sign Up with Google",
                        isHasBg: false,
                        bgColor: .clear,
                        textColor: .black,
                        isIcon: true,
                        icon: "google"
                    ) {
                        print("Sing up with google")
                    }.background(
                        RoundedRectangle(
                            cornerRadius: 50,
                            style: .continuous
                        ).stroke(Color(.gray).opacity(0.2), lineWidth: 1)
                    )
                    CustomBtn(
                        title: "Sign Up with Facebook",
                        isHasBg: false,
                        bgColor: .clear,
                        textColor: .black,
                        isIcon: true,
                        icon: "facebook"
                    ) {
                        print("Sing up with faceboo")
                    }.background(
                        RoundedRectangle(
                            cornerRadius: 50,
                            style: .continuous
                        ).stroke(Color(.gray).opacity(0.2), lineWidth: 1)
                    )
                }.padding(.horizontal)
            }.toolbar {
                ToolbarItem(placement: .principal) {
                    Text("My Profile").font(.title2).bold()
                }
                ToolbarItem {
                    NavigationLink {
                        SettingPage()
                    } label: {
                        Image(systemName: "gearshape").foregroundStyle(.black).bold()
                    }
                }
            }.navigationBarBackButtonHidden()
        }
    }
}

#Preview {
    MyProfilePage()
}
