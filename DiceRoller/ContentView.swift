//
//  ContentView.swift
//  DiceRoller
//
//  Created by USER922-05 on 15/11/2568 BE.
//

import SwiftUI

struct ContentView: View {
    
    @State private var numberDot  = 1
    @State private var numberDot1 = 1
    @State private var numberDot2 = 1
    
    
    
    var body: some View {
        Text("ทอยลูกเต๋า")
            .padding()
            .font(.system(size:40))
            .bold()
        HStack{
            VStack{
                Image (systemName: "die.face.\(numberDot)")
                    .font(.system(size: 100))
                
                Button(action:{
                    
                    withAnimation{
                        numberDot = Int.random(in: 1...6)
                    }
                    
                    numberDot = Int.random(in: 1...6)
                },label:{
                    Text("ทอย")
                })
                .buttonStyle(.bordered)
                
                
            }
            VStack{
                Image (systemName: "die.face.\(numberDot1)")
                    .font(.system(size: 100))
                
                Button(action:{
                    
                    withAnimation{
                        numberDot1 = Int.random(in: 1...6)
                    }
                    
                    numberDot1 = Int.random(in: 1...6)
                },label:{
                    Text("ทอย")
                })
                .buttonStyle(.bordered)
                
                
            }
            VStack{
                Image (systemName: "die.face.\(numberDot2)")
                    .font(.system(size: 100))
                
                Button(action:{
                    
                    withAnimation{
                        numberDot2 = Int.random(in: 1...6)
                    }
                    
                    numberDot2 = Int.random(in: 1...6)
                },label:{
                    Text("ทอย")
                })
                .buttonStyle(.bordered)
            }
        }
        
        
        Text("\(numberDot + numberDot1 + numberDot2)")
            .font(.system(size: 70))
        
        Button(action:{
            numberDot = 1
            numberDot1 = 1
            numberDot2 = 1
        },label:{
            Text("Reset")
                .underline()
        })
    }
}

#Preview {
    ContentView()
}
