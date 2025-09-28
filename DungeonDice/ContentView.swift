//
//  ContentView.swift
//  DungeonDice
//
//  Created by Eno Yoo on 9/28/25.
//

import SwiftUI

struct ContentView: View {
    
    enum Dice: Int {
        case four = 4
        case six = 6
        case eight = 8
        case ten = 10
        case twelve = 12
        case twenty = 20
        case hundred = 100
        
        func roll() -> Int {
            return Int.random(in: 1...self.rawValue)
        }
    }
    
    @State private var resultMessage = ""
    
    var body: some View {
        VStack {
            Text("Dungeon Dice")
                .font(.largeTitle)
                .fontWeight(.black)
                .foregroundStyle(.red)
            
            Spacer()
            
            Text(resultMessage)
                .font(.largeTitle)
                .fontWeight(.medium)
                .foregroundStyle(.black)
                .multilineTextAlignment(.center)
                .frame(height:150)
                .minimumScaleFactor(0.5)
            
            Spacer()
            
            Group {
                HStack {
                    Button("\(Dice.four.rawValue)-Sided") {
                        resultMessage = "You Rolled a \(Dice.four.roll())\n on a \(Dice.four.rawValue)-Sided Dice"
                    }
                    
                    Spacer()
                    
                    Button("\(Dice.six.rawValue)-Sided") {
                        resultMessage = "You Rolled a \(Dice.six.roll())\n on a \(Dice.six.rawValue)-Sided Dice"
                    }
                    
                    Spacer()
                    
                    Button("\(Dice.eight.rawValue)-Sided") {
                        resultMessage = "You Rolled a \(Dice.eight.roll())\n on a \(Dice.eight.rawValue)-Sided Dice"
                    }
                }
                
                HStack {
                    Button("\(Dice.ten.rawValue)-Sided") {
                        resultMessage = "You Rolled a \(Dice.ten.roll())\n on a \(Dice.ten.rawValue)-Sided Dice"
                    }
                    
                    Spacer()
                    
                    Button("\(Dice.twelve.rawValue)-Sided") {
                        resultMessage = "You Rolled a \(Dice.twelve.roll())\n on a \(Dice.twelve.rawValue)-Sided Dice"
                    }
                    
                    Spacer()
                    
                    Button("\(Dice.twenty.rawValue)-Sided") {
                        resultMessage = "You Rolled a \(Dice.twenty.roll())\n on a \(Dice.twenty.rawValue)-Sided Dice"
                    }
                }
                
                Button("\(Dice.hundred.rawValue)-Sided") {
                    resultMessage = "You Rolled a \(Dice.hundred.roll())\n on a \(Dice.hundred.rawValue)-Sided Dice"
                }
                
            }
            .buttonStyle(.glassProminent)
            .tint(.red)
            
            
            
            
            
            
            
        }
        .padding()
        
        
        
    }
}





#Preview {
    ContentView()
}
