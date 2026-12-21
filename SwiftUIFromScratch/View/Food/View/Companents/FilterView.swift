//
//  FilterView.swift
//  SwiftUIFromScratch
//
//  Created by Sharif Sharipov on 21/12/26.
//

import SwiftUI
struct FilterView: View{
    @State var favesShowed: Bool
    @EnvironmentObject var viewModel: FoodListViewModel
    var body: some View {
        Toggle(isOn: $favesShowed){
            Text(viewModel.filterButtonName)
        }
    }
}
