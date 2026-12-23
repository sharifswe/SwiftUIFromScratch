//
//  FoodListView.swift
//  SwiftUIFromScratch
//
//  Created by Sharif Sharipov on 21/12/26.
//
import SwiftUI

struct FoodListView: View {
    @StateObject private var vm = FoodListViewModel()
    @State var favesShowed: Bool = false
    init() {
        UITableView.appearance().separatorStyle = .none
    }
    // это возрвращает View
    var body: some View {
        NavigationView{
            VStack {
                List{
                    /*ForEach(vm.foods){
                     food in Text(food.name)
                 }*/
                    /*Button(action: {self.favesShowed.toggle()}){
                        Text("Switch Faves")
                    }*/
                    FilterView(favesShowed: favesShowed).environmentObject(vm)
                    ForEach(vm.foods){
                        food in if !self.favesShowed || food.isFavorite {
                            NavigationLink(destination: FoodView()){
                                Text(food.name)
                            }
                        }
                    }
                }
            }.navigationBarHidden(false).navigationTitle("Foods")
        }
        
    }
}
#Preview {
    FoodListView()
}

