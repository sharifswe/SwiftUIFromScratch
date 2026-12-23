//
//  CircleIconButton.swift
//  SwiftUIFromScratch
//
//  Created by Sharif Sharipov on 22/12/26.
//
import SwiftUI

struct CircleIconButton: View {
    @Environment(\.colorScheme) private var colorScheme
    let icon: ImageResource
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Image(icon)
                .renderingMode(.template)
                .foregroundStyle(.primary)
                .padding(10)
                .background(Color(.tertiarySystemBackground), in: Circle())
                .shadow(
                    color: .black.opacity(colorScheme == .dark ? 0.35 : 0.12),
                    radius: 6,
                    x: 0,
                    y: 4
                )
        }
        .buttonStyle(.plain)
    }
}
