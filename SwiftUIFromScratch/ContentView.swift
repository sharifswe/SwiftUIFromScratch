//
//  ContentView.swift
//  SwiftUIFromScratch
//
//  Created by Sharif Sharipov on 20/12/26.
//

import SwiftUI

extension Color {
    fileprivate init(hex: UInt) {
        self.init(
            .sRGB,
            red: Double((hex >> 16) & 0xFF) / 255,
            green: Double((hex >> 8) & 0xFF) / 255,
            blue: Double(hex & 0xFF) / 255
        )
    }
    fileprivate static let chatBg = Color(hex: 0x17212B)
    fileprivate static let chatPinned = Color(hex: 0x1F2C39)
    fileprivate static let chatSecondary = Color(hex: 0x8A9AA9)
    fileprivate static let chatAccent = Color(hex: 0x3390EC)
}

struct Chat: Identifiable {
    let id = UUID()
    let initials: String
    let color: Color
    let title: String
    let message: String
    let time: String
    var unread = 0
    var isPinned = false
    static let samples: [Chat] = [
        Chat(
            initials: "DT",
            color: Color(hex: 0x4A90D9),
            title: "Dev team",
            message: "Reliz juma kuni 18:00 da",
            time: "14:32",
            unread: 3,
            isPinned: true
        ),
        Chat(
            initials: "SM",
            color: Color(hex: 0x8E6CC9),
            title: "Saqlangan xabarlar",
            message: "API hujjati.pdf",
            time: "12:10",
            isPinned: true
        ),
        Chat(
            initials: "AZ",
            color: Color(hex: 0xD9824A),
            title: "Aziz",
            message: "Build tayyor bo‘ldimi?",
            time: "15:04",
            unread: 2
        ),
        Chat(
            initials: "DL",
            color: Color(hex: 0x3FA66B),
            title: "Dilnoza",
            message: "Dizaynni yubordim",
            time: "13:47"
        ),
        Chat(
            initials: "QA",
            color: Color(hex: 0xC95A6C),
            title: "QA guruhi",
            message: "2 ta xato topildi",
            time: "11:25",
            unread: 5
        ),
        Chat(
            initials: "JS",
            color: Color(hex: 0x4AA9B5),
            title: "Jasur",
            message: "Rahmat!",
            time: "Kecha"
        ),
    ]
}

struct ChatListView: View {
    var chats = Chat.samples
    var body: some View {
        ScrollView {
            LazyVStack(spacing: 0) {
                ForEach(
                    chats.filter(\.isPinned) + chats.filter { !$0.isPinned }
                ) {
                    ChatRow(chat: $0)
                }
            }
        }
        .safeAreaInset(edge: .top, spacing: 0) { header }
        .overlay(alignment: .bottomTrailing) { composeButton }
        .background(Color.chatBg.ignoresSafeArea())
        .foregroundStyle(.white)
        .preferredColorScheme(.dark)
    }

    private var header: some View {
        HStack(spacing: 14) {
            Button {
            } label: {
                Image(systemName: "line.3.horizontal")
            }
            .accessibilityLabel("Menyu")
            Text("Chatlar").font(.headline)
            Spacer()
            Button {
            } label: {
                Image(systemName: "magnifyingglass")
            }
            .accessibilityLabel("Qidirish")
        }
        .font(.title3)
        .padding(.horizontal, 16)
        .padding(.top, 12)
        .padding(.bottom, 12)
        .background(
            Color.chatPinned.ignoresSafeArea(edges: .top)
        )
    }

    private var composeButton: some View {
        Button {
        } label: {
            Image(systemName: "square.and.pencil")
                .font(.title2)
                .frame(width: 56, height: 56)
                .background(Color.chatAccent, in: Circle())
        }
        .accessibilityLabel("Yangi xabar")
        .padding(16)
    }
}

struct ChatRow: View {
    let chat: Chat
    var body: some View {
        HStack(spacing: 12) {
            Text(chat.initials)
                .fontWeight(.medium)
                .frame(width: 52, height: 52)
                .background(chat.color, in: Circle())

            VStack(spacing: 4) {
                HStack {
                    Text(chat.title).fontWeight(.medium)
                    Spacer()
                    Text(chat.time)
                        .font(.caption)
                        .foregroundStyle(Color.chatSecondary)
                }
                HStack {
                    Text(chat.message)
                        .font(.subheadline)
                        .foregroundStyle(Color.chatSecondary)
                    Spacer()
                    badge
                }
            }
            .lineLimit(1)
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 8)
        .background(chat.isPinned ? Color.chatPinned : .clear)
    }

    @ViewBuilder
    private var badge: some View {
        if chat.unread > 0 {
            Text("\(chat.unread)")
                .font(.caption)
                .padding(.horizontal, 6)
                .frame(minWidth: 20, minHeight: 20)
                .background(Color.chatAccent, in: Capsule())
        } else if chat.isPinned {
            Image(systemName: "pin.fill")
                .font(.caption)
                .foregroundStyle(Color.chatSecondary)
                .accessibilityLabel("Pin qilingan")
        }
    }
}

#Preview {
    ChatListView()
}
/*
import SwiftUI

struct ContentView: View {
    @State private var selection = 0
    // это возрвращает View
    var body: some View {
        TabView(selection: $selection){
            StartView().tabItem{
                VStack{
                    Image(systemName: "bolt")
                    Text("Start")
                }
            }.tag(0)
            FoodListView().tabItem{
                VStack{
                    Image(systemName: "suit.heart")
                    Text("Food")
                }
            }.tag(1)
            AboutView().tabItem{
                VStack{
                    Image(systemName: "star")
                    Text("About")
                }
            }.tag(2)



        }

    }
}

#Preview {
    ContentView()
}
*/
