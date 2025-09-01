//
//  ContentView.swift
//  E-Commerce
//
//  Created by MacBook on 29/8/25.
//

import SwiftUI

struct ContentView: View {
    var slides = ["watchTissot", "bagboy1", "shootnikeWhite", "watchWoman"]
    let timer = Timer.publish(every: 3, on: .main, in: .common).autoconnect()
    @State private var currentPage = 0
    
    // register and login state
    @State private var isRegister = false
    @State private var isLogin = false
    
    var body: some View {
        NavigationStack{
            TabView(selection: $currentPage){
                ForEach(0..<slides.count, id: \.self) { index in
                    VStack{
                        Image(slides[index]).resizable().scaledToFit().cornerRadius(20).tag(index)
                        Text("Various Collection Of The Latest Products").font(.title).bold().multilineTextAlignment(.center)
                        Text("Unveiling innovation – our newest product transforms everyday moments effortlessly.").font(.headline).opacity(0.5).multilineTextAlignment(.center)
                    }.padding(20)
                }
            }
            .tabViewStyle(.page)
            .indexViewStyle(.page(backgroundDisplayMode: .always))
            .onReceive(timer) { _ in
                            withAnimation {
                                currentPage = (currentPage + 1) % slides.count
                            }
                    }
            
            // **** login setion ****
            VStack{
                // create account btn
                CustomBtn(
                    title: "Create Account",
                    isHasBg: true,
                    bgColor: .blue,
                    textColor: .white,
                    isIcon: false,
                    icon: ""
                    
                ){
                        isRegister = true
                        print("Create an account")
                    }
                    .cornerRadius(50)
                    .padding(.horizontal).navigationDestination(isPresented: $isRegister) {
                        CreateAccount()
                    }
                
                // already has account btn
                CustomBtn(
                    title: "Already have an Account",
                    isHasBg: false,
                    bgColor: .clear,
                    textColor: .purple,
                    isIcon: false,
                    icon: ""
                ) {
                        print("Already has account")
                    }.padding(.horizontal)
            }
        }
    }
}

#Preview {
    ContentView()
}
