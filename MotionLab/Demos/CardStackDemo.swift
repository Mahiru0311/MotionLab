import SwiftUI
import CardStack

/// 4. 卡片堆叠 — LINK dadalar/SwiftUI-CardStackView (MIT, SPM) 做 Tinder 式左右滑，
/// 下方再加一段自写的 Cards Swap 轮换（参考 shubham0812/swiftui-animations,
/// Apache-2.0 的 Cards Swap 思路重写）。
struct CardStackDemo: View {
    struct Card: Identifiable {
        let id = UUID()
        let title: String
        let color: Color
        let emoji: String
    }

    @State private var cards: [Card] = [
        Card(title: "仙逆", color: .blue, emoji: "⚔️"),
        Card(title: "请回答1988", color: .pink, emoji: "📺"),
        Card(title: "晴天", color: .orange, emoji: "🎵"),
        Card(title: "星际穿越", color: .purple, emoji: "🚀"),
        Card(title: "千与千寻", color: .teal, emoji: "🐉"),
    ]
    @State private var swiped: [String] = []
    @State private var swapIndex = 0

    private let swapCards = ["红", "橙", "蓝", "绿"]

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                Text("左右滑动卡片（CardStack 库）")
                    .font(.headline)
                CardStack(direction: LeftRight.direction, data: cards, onSwipe: { card, _ in
                    swiped.append("\(card.title)")
                }) { card, _, _ in
                    ZStack {
                        RoundedRectangle(cornerRadius: 20)
                            .fill(card.color.gradient)
                        VStack {
                            Text(card.emoji).font(.system(size: 56))
                            Text(card.title).font(.title2).bold()
                                .foregroundStyle(.white)
                        }
                    }
                    .frame(width: 260, height: 340)
                }
                .frame(height: 360)

                Text(swiped.isEmpty ? "还没有滑走卡片" : "已滑走：\(swiped.joined(separator: "、"))")
                    .font(.footnote).foregroundStyle(.secondary)

                Divider()

                Text("Cards Swap（自写轮换）")
                    .font(.headline)
                ZStack {
                    ForEach(Array(swapCards.enumerated()), id: \.offset) { index, name in
                        let rel = (index - swapIndex + swapCards.count) % swapCards.count
                        RoundedRectangle(cornerRadius: 16)
                            .fill([Color.red, Color.orange, Color.blue, Color.green][index].gradient)
                            .frame(width: 220 - CGFloat(rel) * 16, height: 110)
                            .offset(y: CGFloat(rel) * 12)
                            .opacity(rel == 0 ? 1 : 0.85 - Double(rel) * 0.15)
                            .overlay(Text(name).foregroundStyle(.white).bold())
                    }
                }
                .frame(height: 170)
                .onTapGesture {
                    withAnimation(.spring(response: 0.45, dampingFraction: 0.7)) {
                        swapIndex = (swapIndex + 1) % swapCards.count
                    }
                }
                Text("点按轮换卡片")
                    .font(.footnote).foregroundStyle(.secondary)
            }
            .padding()
        }
    }
}
