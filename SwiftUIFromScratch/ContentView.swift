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
        TabView(selection: $selection) {
            TwoColumnView().environmentObject(TwoColoumViewModel()).tabItem {
                VStack {
                    Image(systemName: "bolt")
                    Text("Start")
                }
            }.tag(0)
            FoodListView().tabItem {
                VStack {
                    Image(systemName: "suit.heart")
                    Text("Food")
                }
            }.environmentObject(
                FoodListViewModel()
            ).tag(1)
            StartView().tabItem {
                VStack {
                    Image(systemName: "bolt")
                    Text("Start")
                }
            }.tag(2)

            AboutView().tabItem {
                VStack {
                    Image(systemName: "star")
                    Text("About")
                }
            }.tag(3)

        }

    }
}

#Preview {
    ContentView()
}
