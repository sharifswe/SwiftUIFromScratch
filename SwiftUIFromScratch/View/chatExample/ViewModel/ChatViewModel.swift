//
//  ChatViewModel.swift
//  SwiftUIFromScratch
//
//  Created by Sharif Sharipov on 23/12/26.
//
import SwiftUI
import Observation

@Observable
final class ChatViewModel {
    var isLocked = false
    var searchText = ""
    var selectedTab = "All"
    var isPinnedSectionHidden = false

    let tabs: [ChatTab]
    private let allPinnedChats: [ChatItem]
    private let allRegularChats: [ChatItem]

    init(
        chats: [ChatItem] = ChatItem.mockData,
        tabs: [ChatTab] = ChatTab.mockData
    ) {
        self.tabs = tabs
        self.allPinnedChats = chats.filter(\.isPinned)
        self.allRegularChats = chats.filter { !$0.isPinned }
    }

    var pinnedChats: [ChatItem] {
        filterBySearch(allPinnedChats)
    }

    var regularChats: [ChatItem] {
        filterBySearch(allRegularChats)
    }

    func toggleLock() {
        isLocked.toggle()
    }

    func selectTab(_ tabId: String) {
        selectedTab = tabId
    }

    func updatePinnedVisibility(_ isHidden: Bool) {
        guard isPinnedSectionHidden != isHidden else { return }
        isPinnedSectionHidden = isHidden
    }

    private func filterBySearch(_ items: [ChatItem]) -> [ChatItem] {
        let query = searchText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !query.isEmpty else { return items }
        return items.filter {
            $0.title.localizedCaseInsensitiveContains(query) ||
            $0.message.localizedCaseInsensitiveContains(query)
        }
    }
}
