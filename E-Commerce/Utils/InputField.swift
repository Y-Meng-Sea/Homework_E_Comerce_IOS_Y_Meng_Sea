import SwiftUI
import Foundation

struct InputField: View {
    var inputTitle: String
    var inputIcon: String
    var inputPlacHolder: String
    var isPwd: Bool
    var isEmail: Bool
    @Binding var inputState: String
    
    var body: some View{
        Text(inputTitle).font(.title2).bold()
        HStack{
            Image(systemName: inputIcon)
            .frame(width: 20)
            .opacity(0.5)
            .bold()
            if isPwd {
                SecureField(inputPlacHolder, text: $inputState)
                Image(systemName: isPwd ? "eye"  : "")
                    .frame(width: 20)
                    .opacity(0.5)
                    .bold()
            }else {
                TextField(inputPlacHolder, text: $inputState)
                    .keyboardType( isEmail ? .emailAddress : .default )
            }
        }
        .padding()
        .background(Color(.gray)
        .opacity(0.1))
        .cornerRadius(20)
    }
}

