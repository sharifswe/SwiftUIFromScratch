//
//  FoodListViewModel.swift
//  SwiftUIFromScratch
//
//  Created by Sharif Sharipov on 21/12/26.
//

import Combine

/*protocol FoodListViewModelProtocol: AnyObject {
 var filterButtonName: String { get }
 }
 class FoodListViewModel: ObservableObject, FoodListViewModelProtocol {
*/
class FoodListViewModel: ObservableObject {
    @Published var foods: [Food] = [
        Food(name: "Apple", isFavorite: false),
        Food(name: "Strawberry", isFavorite: false),
        Food(name: "Tomato", isFavorite: false),
        Food(name: "Banana", isFavorite: false),
    ]

    @Published var filterButtonName: String = "Switch faves"
    @Published var isLoading: Bool = false
 
}
