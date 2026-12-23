//
//  AboutView.swift
//  SwiftUIFromScratch
//
//  Created by Sharif Sharipov on 21/12/26.
//
import SwiftUI

struct AboutView: View {

    @State private var showAuthors = false

    var body: some View {
        VStack {
            Button(action: {
                showAuthors = true
            }) {
                Text("About authors")
            }
            .sheet(isPresented: $showAuthors) {
                AboutAhorsModel()
            }
        }
    }
}


struct AboutAhorsModel: View {

    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            VStack {
                Text("🐶")
            }
            .navigationTitle("About authors")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        dismiss()
                    } label: {
                        Image(systemName: "xmark")
                    }
                }
            }
        }
    }
}
