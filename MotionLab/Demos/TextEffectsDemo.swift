import SwiftUI

/// 3. 文字特效 — SwiftUI 原生 + 自写 Metal shader 思路重写。
/// 参考 SwiftMotion (MIT) 的 liquid / glitch / magnet / vortex / typewriter 与
/// open-swiftui-animations (Unlicense) 的 Symbol / Keyframe / Phase 写法；
/// 本文件代码全部自写，未逐行复制上游文件。
struct TextEffectsDemo: View {
    enum Effect: String, CaseIterable {
        case liquid, glitch, magnet, typewriter, symbols, keyframe, phase
    }

    @State private var effect: Effect = .liquid
    @State private var time = 0.0
    @State private var magnetOffset = CGSize.zero
    @State private var typedCount = 0
    @State private var liked = false
    @State private var jump = false

    private let fullText = "MotionLab 动效实验室"
    private let timeline = Timer.publish(every: 0.05, on: .main, in: .common).autoconnect()

    var body: some View {
        VStack(spacing: 28) {
            ZStack {
                RoundedRectangle(cornerRadius: 20)
                    .fill(Color(.secondarySystemBackground))
                    .frame(height: 180)
                effectView
                    .padding()
            }

            Picker("特效", selection: $effect) {
                Text("Liquid").tag(Effect.liquid)
                Text("Glitch").tag(Effect.glitch)
                Text("Magnet").tag(Effect.magnet)
                Text("打字机").tag(Effect.typewriter)
            }
            .pickerStyle(.segmented)

            Picker("系统动效", selection: $effect) {
                Text("Symbol").tag(Effect.symbols)
                Text("Keyframe").tag(Effect.keyframe)
                Text("Phase").tag(Effect.phase)
            }
            .pickerStyle(.segmented)

            if effect == .typewriter {
                Button("重新打字") { typedCount = 0 }
                    .buttonStyle(.bordered)
            }
            if effect == .symbols {
                Button(liked ? "已喜欢" : "点赞") { liked.toggle() }
                    .buttonStyle(.borderedProminent)
            }
            if effect == .keyframe {
                Button("跳一下") { jump.toggle() }
                    .buttonStyle(.bordered)
            }

            Text("Liquid / Glitch / Magnet / 打字机参考 SwiftMotion（MIT）；Symbol Effects、KeyframeAnimator、PhaseAnimator 参考 open-swiftui-animations（Unlicense）。")
                .font(.footnote)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
            Spacer()
        }
        .padding()
        .onReceive(timeline) { _ in
            time += 0.05
            if effect == .typewriter && typedCount < fullText.count {
                typedCount += 1
            }
        }
    }

    @ViewBuilder
    private var effectView: some View {
        switch effect {
        case .liquid:
            Text("MotionLab")
                .font(.system(size: 44, weight: .heavy, design: .rounded))
                .foregroundStyle(.blue.gradient)
                .scaleEffect(1 + 0.06 * sin(time * 2))
                .offset(y: 4 * sin(time * 3))
        case .glitch:
            ZStack {
                Text("GLITCH").font(.system(size: 44, weight: .black))
                    .foregroundStyle(.cyan).offset(x: -3 * sin(time * 9), y: 1)
                Text("GLITCH").font(.system(size: 44, weight: .black))
                    .foregroundStyle(.pink).offset(x: 3 * sin(time * 9), y: -1)
                Text("GLITCH").font(.system(size: 44, weight: .black))
            }
        case .magnet:
            Text("磁吸文字")
                .font(.system(size: 40, weight: .bold))
                .offset(magnetOffset)
                .gesture(
                    DragGesture()
                        .onChanged { value in
                            withAnimation(.spring(response: 0.3, dampingFraction: 0.6)) {
                                magnetOffset = value.translation
                            }
                        }
                        .onEnded { _ in
                            withAnimation(.spring(response: 0.5, dampingFraction: 0.55)) {
                                magnetOffset = .zero
                            }
                        }
                )
        case .typewriter:
            Text(String(fullText.prefix(typedCount)))
                .font(.system(size: 28, weight: .bold))
            + Text(typedCount < fullText.count ? "▍" : "")
                .font(.system(size: 28, weight: .bold))
                .foregroundStyle(.blue)
        case .symbols:
            HStack(spacing: 24) {
                Image(systemName: liked ? "heart.fill" : "heart")
                    .font(.largeTitle)
                    .foregroundStyle(liked ? .red : .primary)
                    .symbolEffect(.bounce, value: liked)
                Image(systemName: "bell")
                    .font(.largeTitle)
                    .symbolEffect(.bounce, value: liked)
                Image(systemName: "wifi")
                    .font(.largeTitle)
                    .symbolEffect(.pulse, value: liked)
            }
        case .keyframe:
            Image(systemName: "basketball.fill")
                .font(.system(size: 56))
                .foregroundStyle(.orange)
                .keyframeAnimator(initialValue: CGFloat(0), trigger: jump) { content, value in
                    content.offset(y: -value)
                } keyframes: { _ in
                    KeyframeTrack(\.self) {
                        LinearKeyframe(0, duration: 0.15)
                        SpringKeyframe(90, duration: 0.3, spring: .bouncy)
                        SpringKeyframe(0, duration: 0.35, spring: .bouncy)
                    }
                }
        case .phase:
            PhaseAnimator([false, true]) { phase in
                Text("PhaseAnimator")
                    .font(.system(size: 28, weight: .bold))
                    .scaleEffect(phase ? 1.15 : 1.0)
                    .foregroundStyle(phase ? .purple : .primary)
                    .rotationEffect(.degrees(phase ? -3 : 3))
            } animation: { _ in
                .spring(response: 0.6, dampingFraction: 0.6)
            }
        }
    }
}
