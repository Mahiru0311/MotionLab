import SwiftUI

/// 12. 趣味按钮与阴阳开关 — 参考 SwiftMotion (MIT) 的 Duolingo 3D / 果冻 /
/// 磁吸 / 液体填充 / 霓虹辉光 / 弹性胶囊，与 shubham0812 (Apache-2.0) 的
/// YinYang-Toggle 思路；本文件代码全部自写，未逐行复制上游文件。
struct PlayfulButtonsDemo: View {
    @State private var pressed3D = false
    @State private var jellyScale: CGFloat = 1
    @State private var magneticOffset = CGSize.zero
    @State private var fillProgress: Double = 0
    @State private var filling = false
    @State private var glow = false
    @State private var pillExpanded = false
    @State private var yinYangOn = false

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                // Duolingo-style 3D press button.
                Button("Duolingo 3D") {}
                    .font(.headline).foregroundStyle(.white)
                    .padding(.vertical, 14).padding(.horizontal, 32)
                    .background(.green, in: RoundedRectangle(cornerRadius: 14))
                    .shadow(color: .green.opacity(0.6), radius: 0, x: 0, y: pressed3D ? 0 : 6)
                    .offset(y: pressed3D ? 6 : 0)
                    .animation(.spring(response: 0.25, dampingFraction: 0.6), value: pressed3D)
                    .simultaneousGesture(
                        DragGesture(minimumDistance: 0)
                            .onChanged { _ in pressed3D = true }
                            .onEnded { _ in pressed3D = false }
                    )

                // Jelly button.
                Button("果冻按钮") {}
                    .font(.headline).foregroundStyle(.white)
                    .padding(.vertical, 14).padding(.horizontal, 32)
                    .background(.pink, in: RoundedRectangle(cornerRadius: 24))
                    .scaleEffect(jellyScale)
                    .onTapGesture {
                        withAnimation(.spring(response: 0.35, dampingFraction: 0.35)) {
                            jellyScale = 0.82
                        }
                        withAnimation(.spring(response: 0.6, dampingFraction: 0.35).delay(0.08)) {
                            jellyScale = 1
                        }
                    }

                // Magnetic button.
                Text("磁吸按钮")
                    .font(.headline).foregroundStyle(.white)
                    .padding(.vertical, 14).padding(.horizontal, 32)
                    .background(.blue, in: RoundedRectangle(cornerRadius: 24))
                    .offset(magneticOffset)
                    .gesture(
                        DragGesture()
                            .onChanged { value in
                                withAnimation(.spring(response: 0.3, dampingFraction: 0.6)) {
                                    magneticOffset = CGSize(
                                        width: value.translation.width * 0.4,
                                        height: value.translation.height * 0.4)
                                }
                            }
                            .onEnded { _ in
                                withAnimation(.spring(response: 0.5, dampingFraction: 0.5)) {
                                    magneticOffset = .zero
                                }
                            }
                    )

                // Liquid fill button (press and hold).
                ZStack(alignment: .leading) {
                    RoundedRectangle(cornerRadius: 24)
                        .fill(.gray.opacity(0.2))
                    RoundedRectangle(cornerRadius: 24)
                        .fill(.cyan.gradient)
                        .frame(width: 220 * fillProgress)
                    Text("按住填充")
                        .font(.headline).foregroundStyle(.primary)
                        .frame(maxWidth: .infinity, alignment: .center)
                }
                .frame(width: 220, height: 52)
                .clipShape(RoundedRectangle(cornerRadius: 24))
                .gesture(
                    DragGesture(minimumDistance: 0)
                        .onChanged { _ in
                            filling = true
                            withAnimation(.linear(duration: 1.2)) { fillProgress = 1 }
                        }
                        .onEnded { _ in
                            filling = false
                            withAnimation(.easeOut(duration: 0.3)) { fillProgress = 0 }
                        }
                )
                Text(filling ? "填充中…" : (fillProgress >= 1 ? "完成！" : "按住开始填充"))
                    .font(.caption).foregroundStyle(.secondary)

                // Neon glow + elastic pill.
                HStack(spacing: 24) {
                    Button("霓虹辉光") { glow.toggle() }
                        .font(.headline).foregroundStyle(.white)
                        .padding(.vertical, 12).padding(.horizontal, 24)
                        .background(.purple, in: RoundedRectangle(cornerRadius: 24))
                        .shadow(color: .purple.opacity(glow ? 0.9 : 0.3),
                                radius: glow ? 18 : 4)
                        .animation(.easeInOut(duration: 0.4), value: glow)
                    Button(pillExpanded ? "弹性胶囊 · 开" : "弹性胶囊") {
                        withAnimation(.spring(response: 0.5, dampingFraction: 0.45)) {
                            pillExpanded.toggle()
                        }
                    }
                    .font(.headline).foregroundStyle(.white)
                    .padding(.vertical, 12)
                    .padding(.horizontal, pillExpanded ? 36 : 20)
                    .background(.orange, in: Capsule())
                }

                Divider()

                // Yin-Yang toggle: opposite-colour disc behind the S-shaped half,
                // plus two contrasting dots.
                HStack(spacing: 16) {
                    ZStack {
                        Circle()
                            .fill(yinYangOn ? .white : .black)
                            .frame(width: 64, height: 64)
                        YinYangShape()
                            .fill(yinYangOn ? .black : .white)
                            .frame(width: 64, height: 64)
                        Circle()
                            .fill(yinYangOn ? .white : .black)
                            .frame(width: 10, height: 10)
                            .offset(y: -16)
                        Circle()
                            .fill(yinYangOn ? .black : .white)
                            .frame(width: 10, height: 10)
                            .offset(y: 16)
                    }
                    .rotationEffect(.degrees(yinYangOn ? 180 : 0))
                    .animation(.spring(response: 0.6, dampingFraction: 0.65), value: yinYangOn)
                    .onTapGesture { yinYangOn.toggle() }
                    VStack(alignment: .leading) {
                        Text("阴阳开关").bold()
                        Text(yinYangOn ? "阴" : "阳").foregroundStyle(.secondary)
                    }
                    Spacer()
                    Toggle("", isOn: $yinYangOn).labelsHidden()
                }
                .padding(.horizontal, 8)

                Text("按钮参考 SwiftMotion（MIT）；阴阳开关参考 shubham0812 YinYang-Toggle（Apache-2.0）思路重写。")
                    .font(.footnote).foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
            }
            .padding()
        }
    }
}

/// 太极图：两个半圆 + 两个小圆点，用 Shape 自写。
private struct YinYangShape: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        let r = min(rect.width, rect.height) / 2
        let center = CGPoint(x: rect.midX, y: rect.midY)
        path.addArc(center: center, radius: r, startAngle: .degrees(-90),
                    endAngle: .degrees(90), clockwise: false)
        path.addArc(center: CGPoint(x: center.x, y: center.y - r / 2), radius: r / 2,
                    startAngle: .degrees(-90), endAngle: .degrees(90), clockwise: false)
        path.addArc(center: CGPoint(x: center.x, y: center.y + r / 2), radius: r / 2,
                    startAngle: .degrees(90), endAngle: .degrees(270), clockwise: false)
        path.closeSubpath()
        return path
    }
}
