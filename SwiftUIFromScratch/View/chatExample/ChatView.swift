//
//  ChatView.swift
//  SwiftUIFromScratch
//
//  Created by Sharif Sharipov on 22/12/26.
//
import SwiftUI

struct ChatView: View {
    var body: some View {
        ScrollView {
            VStack { Text("Hello") }

            Text("Hello, World!")
                .padding()
                .background(Color.red)
                .background(
                    Color.black
                        .opacity(0.5)
                        .shadow(color: .black, radius: 6, x: 0, y: 4)
                        .blur(radius: 8, opaque: false)
                )
        }
        .navigationTitle("About authors").navigationBarTitleDisplayMode(
            .inline
        ).toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                HStack(spacing: 8) {
                    CircleIconButton(icon: .doublePlus) {
                     
                    }

                    CircleIconButton(icon: .quickrepliesdemo) {
                    
                    }
                }
            }
            .sharedBackgroundVisibility(.hidden)
        }
    }
}
#Preview {
    NavigationStack {
        ChatView()
    }
}
/*

 .padding(.horizontal, 12).padding(.vertical,6).buttonStyle(.plain).background(
     .red,
     in: Capsule()
 )

 HStack(spacing: 12) {
 Button {
 } label: {
     Image(.quickrepliesdemo)
 }

 Button {

 } label: {
     Image(.doublePlus)
 }
}
.buttonStyle(.plain)
.padding(.horizontal, 12)
.padding(.vertical, 6)
.glassEffect(
 .regular.tint(.white.opacity(0.37)).interactive(),
 in: .capsule
)*/
