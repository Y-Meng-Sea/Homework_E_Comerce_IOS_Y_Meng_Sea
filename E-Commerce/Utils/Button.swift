import SwiftUI
import Foundation

struct CustomBtn: View{
    var title: String
    var isHasBg: Bool
    var bgColor: Color
    var textColor: Color
    var isIcon: Bool
    var icon: String
    var action: ()-> Void
    
    var body: some View{
        Button {
            action()
        } label: {
            HStack{
                if isIcon {
                    Image(icon)
                        .resizable()
                        .frame(width: 35, height: 35)
                }
                Text(title).bold( isIcon ? true : false )
            }.frame(maxWidth: .infinity)
                .foregroundStyle(textColor)
                .padding()
                .background(
                    isHasBg ? bgColor : Color.clear
                )
        }
    }
}

