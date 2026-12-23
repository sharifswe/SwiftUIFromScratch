//
//  TwoColoumViewModel.swift
//  SwiftUIFromScratch
//
//  Created by Sharif Sharipov on 23/12/26.
//
import Combine
import Foundation
final class TwoColoumViewModel:ObservableObject{
    @Published var items = [[String]]()
    init(items: [[String]] = [[String]]()) {
        let paired = (1...20).publisher.collect(2)
        paired.collect().sink{
            print("\($0)")
        }
        print(paired)
    }
}
