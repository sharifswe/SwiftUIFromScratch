//
//  CircleIconButton.swift
//  SwiftUIFromScratch
//
//  Created by Sharif Sharipov on 22/12/26.
//
import SwiftUI
struct CircleIconButton: View {
    let icon: ImageResource
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Image(icon)
                .padding(10)
                .background(.white, in: Circle())
                .shadow(color: .black.opacity(0.12), radius: 6, x: 0, y: 4)
        }
        .buttonStyle(.plain)
    }
}
