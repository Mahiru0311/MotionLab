import SwiftUI

/// 5. 钱包卡自动滚动 — 参考 shubham0812/swiftui-animations 的 Auto Scroller
/// (Apache-2.0) 思路自写：卡片自动轮播 + 点按展开，Timer 驱动、手动交互暂停。
struct WalletAutoScrollDemo: View {
    struct WalletCard: Identifiable {
        let id = UUID()
        let name: String
        let number: String
        let balance: String
        let colors: [Color]
    }

    private let cards: [WalletCard] = [
        WalletCard(name: "主卡", number: "•••• 4242", balance: "¥ 12,480", colors: [.blue, .purple]),
        WalletCard(name: "储蓄", number: "•••• 8810", balance: "¥ 86,200", colors: [.green, .teal]),
        WalletCard(name: "旅行", number: "•••• 1033", balance: "¥ 3,150", colors: [.orange, .pink]),
        WalletCard(name: "备用", number: "•••• 7765", balance: "¥ 940", colors: [.indigo, .cyan]),
    ]

    @State private var index = 0
    @State private var expanded = false
    @State private var autoScroll = true

    private let timer = Timer.publish(every: 2.5, on: .main, in: .common).autoconnect()

    var body: some View {
        VStack(spacing: 24) {
            Text("钱包卡自动滚动")
                .font(.headline)

            ZStack {
                ForEach(Array(cards.enumerated()), id: \.element.id) { i, card in
                    let rel = relativeIndex(i)
                    WalletCardView(card: card)
                        .frame(width: 300, height: expanded ? 200 : 170)
                        .offset(y: expanded ? CGFloat(i) * 0 + CGFloat(i - index) * 0 : CGFloat(rel) * 14)
                        .scaleEffect(expanded ? 1 : 1 - CGFloat(rel) * 0.06)
                        .opacity(expanded ? 1 : (rel == 0 ? 1 : 0.9 - Double(rel) * 0.2))
                        .zIndex(Double(cards.count - rel))
                        .offset(y: expanded ? CGFloat(i - index) * 210 : 0)
                        .onTapGesture {
                            withAnimation(.spring(response: 0.45, dampingFraction: 0.75)) {
                                if i == index { expanded.toggle() } else { index = i }
                            }
                        }
                }
            }
            .frame(height: expanded ? 640 : 220)
            .animation(.spring(response: 0.45, dampingFraction: 0.75), value: index)
            .animation(.spring(response: 0.45, dampingFraction: 0.75), value: expanded)

            Toggle("自动滚动", isOn: $autoScroll)
                .padding(.horizontal, 40)
            Text(expanded ? "已展开全部卡片，点按当前卡收起" : "点按最上方卡片展开，点按其他卡切换")
                .font(.footnote).foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
            Spacer()
        }
        .padding()
        .onReceive(timer) { _ in
            guard autoScroll, !expanded else { return }
            withAnimation(.spring(response: 0.45, dampingFraction: 0.75)) {
                index = (index + 1) % cards.count
            }
        }
    }

    private func relativeIndex(_ i: Int) -> Int {
        (i - index + cards.count) % cards.count
    }
}

private struct WalletCardView: View {
    let card: WalletAutoScrollDemo.WalletCard

    var body: some View {
        ZStack(alignment: .leading) {
            LinearGradient(colors: card.colors, startPoint: .topLeading, endPoint: .bottomTrailing)
            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    Text(card.name).bold()
                    Spacer()
                    Image(systemName: "creditcard.fill")
                }
                Spacer()
                Text(card.number).font(.title3).monospacedDigit()
                Text(card.balance).font(.headline)
            }
            .foregroundStyle(.white)
            .padding(20)
        }
        .clipShape(RoundedRectangle(cornerRadius: 20))
        .shadow(radius: 8)
    }
}
