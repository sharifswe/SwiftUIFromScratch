//
//  TwoColumnView.swift
//  SwiftUIFromScratch
//
//  Created by Sharif Sharipov on 23/12/26.
//

import SwiftUI

struct TwoColumnView:View {
    @EnvironmentObject var viewModel: TwoColoumViewModel
    var body: some View {
        ForEach(0..<viewModel.items.count,id:\.self){
            pair in HStack{
                ForEach(viewModel.items[pair],id: \.self){
                    number in ZStack{
                        RoundedRectangle(cornerRadius: 20).foregroundColor(.gray)
                        Text("\(number)")
                    }.background(.gray).frame(minWidth: .infinity).frame(height: 40).padding(20)
                }
            }
        }.padding(.leading,16).padding(.trailing,16)
    }
}
#Preview {
    TwoColumnView()
}
