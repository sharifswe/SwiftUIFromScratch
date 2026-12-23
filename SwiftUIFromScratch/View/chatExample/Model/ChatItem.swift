//
//  ChatItem.swift
//  SwiftUIFromScratch
//
//  Created by Sharif Sharipov on 23/12/26.
//

import Foundation

struct ChatItem: Identifiable, Equatable, Hashable {
    let id: Int
    let title: String
    let sender: String?
    let message: String
    let time: String
    let isMuted: Bool
    let isPinned: Bool
    let isReadByOther: Bool
    let unreadCount: Int
    let avatarLetter: String
}

struct ChatTab: Identifiable, Equatable, Hashable {
    let id: String
    let title: String
    let count: Int
}

extension ChatItem {
    static let mockData: [ChatItem] = [
        ChatItem(id: 1, title: "Schizophrenic sperms", sender: "You", message: "Closer to lung cancer than a stable", time: "9:41 PM", isMuted: true, isPinned: true, isReadByOther: true, unreadCount: 0, avatarLetter: "S"),
        ChatItem(id: 2, title: "Malekula", sender: nil, message: "Mikkimaus", time: "9:41 PM", isMuted: true, isPinned: true, isReadByOther: false, unreadCount: 0, avatarLetter: "M"),
        ChatItem(id: 3, title: "Swift UI", sender: nil, message: "Fotografiya", time: "BT", isMuted: false, isPinned: true, isReadByOther: false, unreadCount: 0, avatarLetter: "S"),
        ChatItem(id: 4, title: "UOSS/Boshqa", sender: "Samurai", message: "Qaysi repo bu?", time: "9:41 PM", isMuted: true, isPinned: false, isReadByOther: false, unreadCount: 2, avatarLetter: "U"),
        ChatItem(id: 5, title: "Asosiy", sender: "Orzklv", message: "Mac keldi", time: "9:41 PM", isMuted: true, isPinned: false, isReadByOther: false, unreadCount: 1, avatarLetter: "A"),
        ChatItem(id: 6, title: "Umumiy", sender: "Murotxonov", message: "DM yozdim", time: "9:41 PM", isMuted: false, isPinned: false, isReadByOther: false, unreadCount: 0, avatarLetter: "U"),
        ChatItem(id: 7, title: "Kisi-Kisi Myau-Myau", sender: "Xabibulloh", message: "Ehh", time: "9:41 PM", isMuted: true, isPinned: false, isReadByOther: false, unreadCount: 5, avatarLetter: "K"),
        ChatItem(id: 8, title: "iOS Developers UZ", sender: "Azizbek", message: "SwiftUI NavigationStack muammosi hal bo'ldi", time: "9:30 PM", isMuted: true, isPinned: false, isReadByOther: false, unreadCount: 12, avatarLetter: "I"),
        ChatItem(id: 9, title: "Design Team", sender: "Madina", message: "Figma linkni yangiladim, ko'rib chiqinglar", time: "9:15 PM", isMuted: false, isPinned: false, isReadByOther: true, unreadCount: 0, avatarLetter: "D"),
        ChatItem(id: 10, title: "Backend Squad", sender: "Sardor", message: "Staging server restart qilindi", time: "8:50 PM", isMuted: true, isPinned: false, isReadByOther: false, unreadCount: 3, avatarLetter: "B"),
        ChatItem(id: 11, title: "Oila", sender: "Ona", message: "Kechki ovqatga kelasanmi?", time: "8:20 PM", isMuted: false, isPinned: false, isReadByOther: false, unreadCount: 1, avatarLetter: "O"),
        ChatItem(id: 12, title: "QA & Testing", sender: "Dilshod", message: "Build #412 da crash topildi", time: "7:45 PM", isMuted: true, isPinned: false, isReadByOther: false, unreadCount: 0, avatarLetter: "Q"),
        ChatItem(id: 13, title: "Freelance Projects", sender: "You", message: "Ertaga ertalab yuboraman", time: "7:10 PM", isMuted: false, isPinned: false, isReadByOther: true, unreadCount: 0, avatarLetter: "F"),
        ChatItem(id: 14, title: "Tech News", sender: nil, message: "Apple yangi Xcode versiyasini chiqardi", time: "6:30 PM", isMuted: true, isPinned: false, isReadByOther: false, unreadCount: 8, avatarLetter: "T"),
        ChatItem(id: 15, title: "Futbol", sender: "Jamshid", message: "Bugun soat 21:00 da maydonga", time: "5:55 PM", isMuted: false, isPinned: false, isReadByOther: false, unreadCount: 4, avatarLetter: "F"),
        ChatItem(id: 16, title: "Saved Messages", sender: nil, message: "https://developer.apple.com/documentation/swiftui", time: "4:12 PM", isMuted: false, isPinned: false, isReadByOther: true, unreadCount: 0, avatarLetter: "S")
    ]
}

extension ChatTab {
    static let mockData: [ChatTab] = [
        ChatTab(id: "All", title: "All", count: 1),
        ChatTab(id: "Chats", title: "Chats", count: 1),
        ChatTab(id: "Rooms", title: "Rooms", count: 1),
        ChatTab(id: "Favourites", title: "Favourites", count: 1)
    ]
}
