//
//  FoodModel.swift
//  SwiftUIFromScratch
//
//  Created by Sharif Sharipov on 21/12/26.
//

import Foundation
struct Food :Identifiable {
    let id = UUID()
    let name: String
    let isFavorite: Bool
    init(name: String, isFavorite: Bool) {
        self.name = name
        self.isFavorite = isFavorite
    }
    
}
