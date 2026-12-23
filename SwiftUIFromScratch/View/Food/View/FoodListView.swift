//
//  FoodListView.swift
//  SwiftUIFromScratch
//
//  Created by Sharif Sharipov on 21/12/26.
//
import SwiftUI

struct FoodListView: View {
    @EnvironmentObject var vm: FoodListViewModel
    @State var favesShowed: Bool = false
    init() {
        UITableView.appearance().separatorStyle = .none
    }
    // это возрвращает View
    var body: some View {
        NavigationView {
          Group {
                List {
                    if vm.isLoading {
                        ActivityUiView(isAnimating: true).scaleEffect(2)
                    }else {
                        FilterView(favesShowed: favesShowed).environmentObject(vm)
                        ForEach(vm.foods) {
                            food in
                            if !self.favesShowed || food.isFavorite {
                                NavigationLink(destination: FoodView()) {
                                    Text(food.name)
                                }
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
