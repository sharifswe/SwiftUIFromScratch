//
//  ActivityUiView.swift
//  SwiftUIFromScratch
//
//  Created by Sharif Sharipov on 23/12/26.
//
import SwiftUI
import UIKit

struct ActivityUiView: UIViewRepresentable {
    var isAnimating: Bool

    func makeUIView(context: Context) -> UIActivityIndicatorView {
        let view = UIActivityIndicatorView(style: .medium)
        return view
    }

    func updateUIView(_ uiView: UIActivityIndicatorView, context: Context) {
        if isAnimating {
            uiView.startAnimating()
        } else {
            uiView.stopAnimating()
        }
    }
}
