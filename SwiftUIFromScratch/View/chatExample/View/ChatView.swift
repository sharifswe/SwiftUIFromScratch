//
//  ChatView.swift
//  SwiftUIFromScratch
//
//  Created by Sharif Sharipov on 22/12/26.
//
import SwiftUI

struct ChatView: View {
    @State private var viewModel = ChatViewModel()
    private let pinnedBg = Color(.secondarySystemBackground)

    var body: some View {
        ScrollView {
            LazyVStack(spacing: 0, pinnedViews: [.sectionHeaders]) {
                SearchBarView(searchText: $viewModel.searchText)
                    .padding(.horizontal, 16)
                    .padding(.top, 8)
                    .padding(.bottom, 10)
                    .background(pinnedBg)

                Section {
                    if !viewModel.pinnedChats.isEmpty {
                        VStack(spacing: 0) {
                            ForEach(viewModel.pinnedChats) { chat in
                                ChatRowView(chat: chat)
                                    .equatable()
                                Divider()
                                    .padding(.leading, 82)
                            }
                        }
                        .background(pinnedBg)
                        .onGeometryChange(for: Bool.self) { proxy in
                            proxy.frame(in: .named("chatScroll")).maxY <= 0
                        } action: { isHidden in
                            withAnimation(.easeInOut(duration: 0.2)) {
                                viewModel.updatePinnedVisibility(isHidden)
                            }
                        }
                    }

                    ForEach(viewModel.regularChats) { chat in
                        ChatRowView(chat: chat)
                            .equatable()
                            .background(Color(.systemBackground))
                        Divider()
                            .padding(.leading, 82)
                            .background(Color(.systemBackground))
                    }
                } header: {
                    FilterTabsView(
                        tabs: viewModel.tabs,
                        selectedTab: viewModel.selectedTab,
                        onSelect: { tabId in
                            withAnimation(.snappy(duration: 0.2)) {
                                viewModel.selectTab(tabId)
                            }
                        }
                    )
                    .padding(.horizontal, 16)
                    .padding(.vertical, 8)
                }
            }
        }
        .coordinateSpace(name: "chatScroll")
        .background {
            VStack(spacing: 0) {
                viewModel.isPinnedSectionHidden ? Color(.systemBackground) : pinnedBg
                Color(.systemBackground)
            }
            .ignoresSafeArea()
        }
        .navigationBarTitleDisplayMode(.inline)
        .toolbarBackground(
            viewModel.isPinnedSectionHidden ? Color(.systemBackground) : pinnedBg,
            for: .navigationBar
        )
        .toolbarBackground(.visible, for: .navigationBar)
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                Button {
         
                } label: {
                    Image(systemName: "person.crop.circle.fill")
                        .resizable()
                        .scaledToFill()
                        .frame(width: 36, height: 36)
                        .clipShape(Circle())
                        .foregroundStyle(.pink.gradient)
                }
            }

            ToolbarItem(placement: .principal) {
                LockTitleButton(isLocked: viewModel.isLocked) {
                    withAnimation(.spring(duration: 0.25)) {
                        viewModel.toggleLock()
                    }
                }
            }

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


private struct LockTitleButton: View {
    let isLocked: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 6) {
                Image(systemName: isLocked ? "lock.fill" : "lock.open.fill")
                    .font(.subheadline)
                    .contentTransition(.symbolEffect(.replace))
                Text("All chats")
                    .font(.headline)
            }
            .foregroundStyle(.primary)
        }
        .buttonStyle(.plain)
    }
}

private struct SearchBarView: View {
    @Binding var searchText: String

    var body: some View {
        HStack(spacing: 6) {
            Spacer()
            Image(systemName: "magnifyingglass")
                .foregroundStyle(.secondary)
            TextField("Search", text: $searchText)
                .fixedSize()
            Spacer()
        }
        .padding(.vertical, 9)
        .padding(.horizontal, 16)
        .background(Color(.tertiarySystemFill), in: Capsule())
    }
}

private struct FilterTabsView: View {
    let tabs: [ChatTab]
    let selectedTab: String
    let onSelect: (String) -> Void

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                ForEach(tabs) { tab in
                    let isSelected = selectedTab == tab.id
                    Button {
                        onSelect(tab.id)
                    } label: {
                        HStack(spacing: 6) {
                            Text(tab.title)
                                .font(.subheadline)
                                .fontWeight(isSelected ? .semibold : .regular)
                                .foregroundStyle(.primary)

                            Text("\(tab.count)")
                                .font(.caption2.bold())
                                .foregroundStyle(.white)
                                .frame(width: 18, height: 18)
                                .background(Color.blue.opacity(0.85), in: Circle())
                        }
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .background(
                            isSelected ? Color(.systemGray4).opacity(0.6) : Color.clear,
                            in: Capsule()
                        )
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(4)
        }
        .background(.regularMaterial, in: Capsule())
    }
}

private struct ChatRowView: View, Equatable {
    let chat: ChatItem

    private static let avatarGradient = LinearGradient(
        colors: [Color.blue.opacity(0.55), Color.blue.opacity(0.85)],
        startPoint: .top,
        endPoint: .bottom
    )

    static func == (lhs: ChatRowView, rhs: ChatRowView) -> Bool {
        lhs.chat == rhs.chat
    }

    var body: some View {
        HStack(spacing: 12) {
            Circle()
                .fill(Self.avatarGradient)
                .frame(width: 56, height: 56)
                .overlay {
                    Text(chat.avatarLetter)
                        .font(.title2.bold())
                        .foregroundStyle(.white)
                }

            VStack(alignment: .leading, spacing: 3) {
                HStack(spacing: 4) {
                    Text(chat.title)
                        .font(.system(size: 16, weight: .semibold))
                        .lineLimit(1)

                    if chat.isMuted {
                        Image(systemName: "bell.slash.fill")
                            .font(.caption2)
                            .foregroundStyle(.secondary)
                    }
                }

                if let sender = chat.sender {
                    Text(sender)
                        .font(.system(size: 14))
                        .foregroundStyle(.primary)
                        .lineLimit(1)
                }

                Text(chat.message)
                    .font(.system(size: 14))
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
            }

            Spacer(minLength: 8)

            VStack(alignment: .trailing, spacing: 10) {
                HStack(spacing: 3) {
                    if chat.isReadByOther {
                        Image(systemName: "checkmark.message")
                            .font(.caption2)
                            .foregroundStyle(.blue)
                    }
                    Text(chat.time)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }

                if chat.isPinned {
                    Image(systemName: "pin.fill")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .rotationEffect(.degrees(45))
                } else if chat.unreadCount > 0 {
                    Text("\(chat.unreadCount)")
                        .font(.caption2.bold())
                        .foregroundStyle(.white)
                        .frame(minWidth: 20, minHeight: 20)
                        .background(Color.blue.opacity(0.85), in: Circle())
                } else {
                    Color.clear.frame(width: 20, height: 20)
                }
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 10)
        .contentShape(Rectangle())
    }
}

#Preview {
    NavigationStack {
        ChatView()
    }
}
