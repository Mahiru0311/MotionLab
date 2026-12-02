import SwiftUI
import Lottie

/// 11. Lottie 动画 — LINK airbnb/lottie-ios (Apache-2.0, SPM)。
/// 动画资产用 lottie-ios 自带 Tests/Samples 里的 9squares_AlBoardman.json
/// (Apache-2.0，见 ThirdPartyNotices)，不从不明来源拖 json。
struct LottieDemo: View {
    @State private var playing = true
    @State private var speed: Double = 1.0
    @State private var loopIndex = 0 // 0 loop, 1 play once, 2 auto-reverse

    var body: some View {
        VStack(spacing: 20) {
            LottiePlayerView(playing: playing, speed: speed, loopMode: loopMode)
                .frame(width: 300, height: 300)
                .background(Color(.secondarySystemBackground), in: RoundedRectangle(cornerRadius: 24))

            HStack(spacing: 16) {
                Button(playing ? "暂停" : "播放") { playing.toggle() }
                    .buttonStyle(.borderedProminent)
                Picker("循环", selection: $loopIndex) {
                    Text("循环").tag(0)
                    Text("一次").tag(1)
                    Text("往返").tag(2)
                }
                .pickerStyle(.segmented)
                .frame(width: 200)
            }

            HStack {
                Text("速度")
                Slider(value: $speed, in: 0.25...2.0, step: 0.25)
                Text(String(format: "%.2fx", speed)).monospacedDigit()
            }
            .padding(.horizontal, 40)

            Text("动画：9squares_AlBoardman.json，来自 lottie-ios 仓库自带示例（Apache-2.0）。")
                .font(.footnote).foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
            Spacer()
        }
        .padding()
    }

    private var loopMode: LottieLoopMode {
        switch loopIndex {
        case 1: return .playOnce
        case 2: return .autoReverse
        default: return .loop
        }
    }
}

/// UIKit 包装：LottieAnimationView 的 API 比 SwiftUI LottieView 的修饰符更稳定。
private struct LottiePlayerView: UIViewRepresentable {
    let playing: Bool
    let speed: Double
    let loopMode: LottieLoopMode

    func makeUIView(context: Context) -> LottieAnimationView {
        let view = LottieAnimationView()
        view.animation = LottieAnimation.named("9squares_AlBoardman")
        view.contentMode = .scaleAspectFit
        view.backgroundBehavior = .pauseAndRestore
        return view
    }

    func updateUIView(_ view: LottieAnimationView, context: Context) {
        view.animationSpeed = CGFloat(speed)
        view.loopMode = loopMode
        if playing {
            if !view.isAnimationPlaying { view.play() }
        } else {
            view.pause()
        }
    }
}
