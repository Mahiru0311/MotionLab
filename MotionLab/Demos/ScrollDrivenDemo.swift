import SwiftUI

/// 9. 滚动驱动动画 — Gemini / fluid-interfaces 均为 UIKit 老库，不 LINK；
/// 只借 WWDC18《流畅界面》设计原则（弹簧、橡皮筋、动量、加速暂停），
/// 用 SwiftUI ScrollView + GeometryReader 重写。
struct ScrollDrivenDemo: View {
    var body: some View {
        VStack(spacing: 0) {
            HStack {
                Text("滚动驱动动画").font(.headline)
                Spacer()
            }
            .padding(.horizontal)

            ScrollView {
                VStack(spacing: 16) {
                    ForEach(0..<12) { i in
                        GeometryReader { proxy in
                            let frame = proxy.frame(in: .scrollView)
                            let midY = frame.midY
                            // Rubber-banding: cards shrink and fade as they leave the centre.
                            let distance = abs(midY - 300)
                            let scale = max(0.7, 1 - distance / 900)
                            let opacity = max(0.35, 1 - distance / 700)
                            RoundedRectangle(cornerRadius: 18)
                                .fill(gradient(for: i))
                                .frame(height: 120)
                                .scaleEffect(scale)
                                .opacity(opacity)
                                .rotation3DEffect(
                                    .degrees(Double((midY - 300) / 25)),
                                    axis: (x: 1, y: 0, z: 0), perspective: 0.7)
                                .overlay(
                                    Text("卡片 \(i + 1)")
                                        .font(.title3).bold().foregroundStyle(.white))
                        }
                        .frame(height: 120)
                    }
                }
                .padding()
                .scrollTargetLayout()
            }
            .scrollTargetBehavior(.viewAligned)
            .scrollBounceBehavior(.basedOnSize)

            VStack(alignment: .leading, spacing: 4) {
                Text("弹簧：卡片回弹对齐（.viewAligned）；橡皮筋：越过中心缩放渐隐；动量：快速滑动后惯性减速；加速暂停：滚动结束时减速停稳。")
                    .font(.footnote).foregroundStyle(.secondary)
            }
            .padding()
        }
    }

    private func gradient(for i: Int) -> LinearGradient {
        let pairs: [(Color, Color)] = [
            (.blue, .purple), (.pink, .orange), (.green, .teal),
            (.indigo, .blue), (.red, .pink), (.orange, .yellow),
        ]
        let pair = pairs[i % pairs.count]
        return LinearGradient(colors: [pair.0, pair.1],
                              startPoint: .topLeading, endPoint: .bottomTrailing)
    }
}
