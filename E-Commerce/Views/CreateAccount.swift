import SwiftUI
import Foundation

struct CreateAccount: View{
    @State private var username: String = ""
    @State private var email: String = ""
    @State private var password: String = ""
    @State private var isCreatsAccount = false
    
    var body: some View{
        NavigationStack{
            VStack(alignment: .leading){
                Text("Create Account")
                    .font(.title)
                    .bold()
                Text("Start learning with create your account")
                    .opacity(0.5)
                
                // input form
                Form{
                    // input user name
                    InputField(
                        inputTitle: "Username",
                        inputIcon: "person",
                        inputPlacHolder: "Create your username",
                        isPwd: false,
                        isEmail: false,
                        inputState: $username)
                    
                    // input phone number
                    InputField(
                        inputTitle: "Email or Phone Number",
                        inputIcon: "envelope",
                        inputPlacHolder: "Enter your email or phone number",
                        isPwd: false,
                        isEmail: true,
                        inputState: $email)
                    
                    // input password
                    InputField(
                        inputTitle: "Password",
                        inputIcon: "exclamationmark.lock",
                        inputPlacHolder: "Create your password",
                        isPwd: true,
                        isEmail: false,
                        inputState: $password)
                }.formStyle(.columns).padding()
                
                // button section
                VStack{
                    // create account button
                    CustomBtn(
                        title: "Create Account",
                        isHasBg: true, bgColor: .blue,
                        textColor: .white,
                        isIcon: false,
                        icon: ""
                    ) {
                        print("Create an acount")
                        isCreatsAccount = true
                    }
                    .cornerRadius(50)
                    .navigationDestination(isPresented: $isCreatsAccount) {
                        // navigate to homepage when create an acc
                        HeroPage().navigationBarBackButtonHidden()
                    }
                    
                    Text("or using another method")
                        .opacity(0.5)
                    
                    // sign up with google
                    CustomBtn(
                        title: "SignUp with Google",
                        isHasBg: false, bgColor: .clear,
                        textColor: .black,
                        isIcon: true,
                        icon: "google"
                    ) {
                        print("Sign up with google")
                    }.background(RoundedRectangle(
                        cornerRadius: 50,
                        style: .continuous
                    ).stroke(Color(.gray).opacity(0.2), lineWidth: 1 )
                    )
                    
                    // sign up with facebook
                    CustomBtn(
                        title: "SignUp with Google",
                        isHasBg: false, bgColor: .clear,
                        textColor: .black,
                        isIcon: true,
                        icon: "facebook"
                    ) {
                        print("Sign up with google")
                    }.background(RoundedRectangle(
                        cornerRadius: 50,
                        style: .continuous
                    ).stroke(Color(.gray).opacity(0.2), lineWidth: 1 )
                    )
                }
            }.padding()
        }
    }
}

#Preview{
    CreateAccount()
}

