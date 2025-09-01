import SwiftUI
import Foundation

struct OrderCard: View {
    var orderStatus: Bool
    var image: String
    var title: String
    var desc: String
    var price: Double
    var productColor: String
    var qty: Int
    
    var body: some View {
        VStack{
            HStack{
                HStack{
                    Image(image).resizable().scaledToFit().frame(width: 100).cornerRadius(20)
                    VStack(alignment: .leading){
                        Text(title).bold().font(.headline)
                        HStack{
                            Text("Color:").opacity(0.5)
                            Text(productColor).bold()
                        }.font(.subheadline)
                        HStack{
                                Text("Qty:").opacity(0.5)
                                Text(String(qty)).bold()
                            
                        }.font(.subheadline)
                    }
                }
                VStack{
                    Button {
                        // print
                    } label: {
                        Text(orderStatus ? "Completed" : "OnProgress")
                            .foregroundStyle(orderStatus ? .green : .yellow )
                            .bold()
                            .font(.headline)
                            .padding(.horizontal,10)
                            .padding(.vertical,5)
                            .background(RoundedRectangle(
                                cornerRadius: 10,
                                style: .continuous)
                            .stroke(Color(orderStatus ? .green : .yellow ), lineWidth: 1))
                    }
                    Text(String(price)).bold().font(.headline)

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

