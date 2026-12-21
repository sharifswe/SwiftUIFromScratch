//
//  ContentView.swift
//  SwiftUIFromScratch
//
//  Created by Sharif Sharipov on 20/12/26.
//

import SwiftUI

struct ContentView: View {
    @State private var selection = 0
    // это возрвращает View
    var body: some View {
        TabView(selection: $selection){
            FoodListView().tabItem{
                VStack{
                    Image(systemName: "suit.heart")
                    Text("Food")
                }
            }.tag(0)
            AboutVidw().tabItem{
                VStack{
                    Image(systemName: "star")
                    Text("About")
                }
            }.tag(1)
     
        }
        
    }
}

#Preview {
    ContentView()
}
