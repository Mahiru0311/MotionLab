import SwiftUI

/// 10. 共享元素转场 — Hero 是 UIKit 转场库，不 LINK；
/// 用 SwiftUI 原生 matchedGeometryEffect + navigationTransition 实现。
struct SharedElementDemo: View {
    struct Item: Identifiable {
        let id = UUID()
        let title: String
        let color: Color
        let emoji: String
    }

    private let items: [Item] = [
        Item(title: "仙逆", color: .blue, emoji: "⚔️"),
        Item(title: "晴天", color: .orange, emoji: "🎵"),
        Item(title: "星际穿越", color: .purple, emoji: "🚀"),
        Item(title: "千与千寻", color: .teal, emoji: "🐉"),
    ]

    @Namespace private var namespace
    @State private var selected: Item?

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                Text("点按卡片，封面放大到详情页")
                    .font(.headline)
                LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 16) {
                    ForEach(items) { item in
                        Button {
                            withAnimation(.spring(response: 0.45, dampingFraction: 0.75)) {
                                selected = item
                            }
                        } label: {
                            ZStack {
                                RoundedRectangle(cornerRadius: 18)
                                    .fill(item.color.gradient)
                                    .matchedGeometryEffect(id: "card-\(item.id)", in: namespace)
                                VStack {
                                    Text(item.emoji).font(.system(size: 44))
                                    Text(item.title).bold().foregroundStyle(.white)
                                }
                            }
                            .frame(height: 150)
                        }
                        .buttonStyle(.plain)
                    }
                }
                Text("共享元素用 matchedGeometryEffect；详情以全屏覆盖呈现，关闭时缩回原位。")
                    .font(.footnote).foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
            }
            .padding()
        }
        .fullScreenCover(item: $selected) { item in
            SharedElementDetail(item: item, namespace: namespace) {
                selected = nil
            }
        }
    }
}

private struct SharedElementDetail: View {
    let item: SharedElementDemo.Item
    let namespace: Namespace.ID
    let onClose: () -> Void

    var body: some View {
        ZStack(alignment: .topTrailing) {
            RoundedRectangle(cornerRadius: 0)
                .fill(item.color.gradient)
                .matchedGeometryEffect(id: "card-\(item.id)", in: namespace)
                .ignoresSafeArea()
            VStack(spacing: 16) {
                Text(item.emoji).font(.system(size: 96))
                Text(item.title).font(.largeTitle).bold().foregroundStyle(.white)
                Text("这是详情页：封面从画廊位置 zoom 放大而来，关闭时缩回原位。")
                    .foregroundStyle(.white.opacity(0.85))
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 32)
                Button("关闭") { onClose() }
                    .buttonStyle(.borderedProminent)
                    .tint(.white)
                    .foregroundStyle(item.color)
            }
            .padding(.top, 120)
            Button(action: onClose) {
                Image(systemName: "xmark.circle.fill")
                    .font(.title)
                    .foregroundStyle(.white.opacity(0.8))
            }
            .padding()
        }
    }
}
