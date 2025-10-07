//
//  home_screen.swift
//  Card Game
//
//  Created by CVLNT-MAC on 02/10/2025.
//

import SwiftUI


struct HomeView: View {
    var body: some View {
        HomeScreenBody()
    }
}



struct HomeScreenBody: View {
    @State var player : String = "card2"
    @State var cpu : String = "card3"
    @State var playerScore: Int = 0
    @State var cpuScore :Int = 0
    
    var body: some View {
        ZStack{
            Image(.backgroundCloth).resizable().ignoresSafeArea()
            VStack{
                Spacer()
                Image("logo")
                Spacer()
                HStack{
                    Spacer()
                    Image(player)
                    Spacer()
                    Image(cpu)
                    Spacer()
                }
                Spacer()
                Button(action: {
                    deal()
                    
                }) {
                    Image("button")
                }
                
                Spacer()
                HStack{
                    Spacer()
                    VStack{
                        Text("Player").fontWeight( .bold).font(.headline).padding(.bottom,10)
                        
                        Text(String(playerScore)).font(.largeTitle)
                    }
                    Spacer()
                    VStack{
                        Text("CPU").fontWeight(.bold).font(.headline).padding(.bottom,10)
                        Text(String(cpuScore)).font(.largeTitle)
                    }
                    Spacer()
                }.foregroundColor(.white)
                Spacer()
            }
        }
    }
    
    func deal(){
        /// swap cards first
        let playerCardNum = Int.random(in: 2...14)
        let cpuCardNum = Int.random(in: 2...14)
        
        
        player = "card\(playerCardNum)"
        cpu = "card\(cpuCardNum)"
        
        /// compare the scores and update
        if playerCardNum > cpuCardNum{
            playerScore += 1
        }
        else if playerCardNum < cpuCardNum{
            cpuScore += 1
        }
        
    }
}

#Preview {
    HomeView()
}


