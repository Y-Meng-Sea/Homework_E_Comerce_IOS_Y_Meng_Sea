import SwiftUI
import Foundation

struct OrderCard: View {
    var orderStatus: Bool = false
    
    var body: some View {
        VStack{
            HStack{
                HStack{
                    Image("bagboy1").resizable().scaledToFit().frame(width: 100).cornerRadius(20)
                    VStack(alignment: .leading){
                        Text("Big Bag Limited Edition 29").bold().font(.headline)
                        Group{
                            HStack{
                                Text("Color:").opacity(0.5)
                                Text("White").bold()
                            }
                            HStack{
                                
                                    Text("Qty:").opacity(0.5)
                                    Text("20").bold()
                                
                            }
                        }.font(.subheadline)

                    }
                }
                VStack{
                    Button {
                        // print
                    } label: {
                        Text(orderStatus ? "OnProgress" : "Completed")
                            .foregroundStyle(orderStatus ? .yellow : .green)
                            .bold()
                            .font(.headline)
                            .padding(.horizontal,10)
                            .padding(.vertical,5)
                            .background(RoundedRectangle(
                                cornerRadius: 10,
                                style: .continuous)
                            .stroke(Color(orderStatus ? .yellow : .green), lineWidth: 1))
                    }
                    Text("$ 100.00").bold().font(.headline)

                }
            }
            HStack{
                Button{
                    //
                } label: {
                    Text("Detail")
                        .padding(.horizontal)
                        .padding(.vertical,7)
                        .frame(maxWidth: .infinity)
                        .foregroundStyle(.black)
                        .bold()
                        .background(RoundedRectangle(
                        cornerRadius: 50,
                        style: .continuous)
                            .stroke(Color(.gray).opacity(0.5), lineWidth: 2))
                }
                
                Button{
                    //
                } label: {
                    Text("Tracking")
                        .padding(.horizontal)
                        .padding(.vertical,7)
                        .frame(maxWidth: .infinity)
                        .foregroundStyle(.white)
                        .bold()
                        .background(.blue)
                        .cornerRadius(50)
                }
            }
        }
        .padding()
        .background(RoundedRectangle(
            cornerRadius: 25,
            style: .continuous
        )
        .stroke(Color(.gray)
        .opacity(0.2), lineWidth: 2))
        .padding(.horizontal,5)
        
    }
}

