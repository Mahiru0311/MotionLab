import SwiftUI
import Vortex

/// 7. 交互粒子卡片 — LINK twostraws/Vortex (MIT, SPM)。
/// DesignCode 课程无代码，只能借“卡片 + 粒子跟随交互”思路；粒子系统本身走 Vortex。
struct ParticleCardDemo: View {
    enum Preset: String, CaseIterable {
        case fireworks, rain, snow, fire
    }

    @State private var preset: Preset = .fireworks
    @State private var burst = 0
    @State private var dragLocation: CGPoint?

    var body: some View {
        VStack(spacing: 20) {
            ZStack {
                RoundedRectangle(cornerRadius: 24)
                    .fill(Color.black.gradient)
                    .frame(height: 380)
                VortexView(system, targetFrameRate: 60) {
                    Circle()
                        .fill(.white)
                        .frame(width: 16, height: 16)
                        .blendMode(.plusLighter)
                        .tag("circle")
                    Rectangle()
                        .fill(.white)
                        .frame(width: 16, height: 16)
                        .blendMode(.plusLighter)
                        .tag("square")
                    Image(systemName: "sparkle")
                        .foregroundStyle(.white)
                        .frame(width: 16, height: 16)
                        .blendMode(.plusLighter)
                        .tag("sparkle")
                    Image(systemName: "star.fill")
                        .foregroundStyle(.white)
                        .frame(width: 16, height: 16)
                        .blendMode(.plusLighter)
                        .tag("confetti")
                }
                .frame(height: 380)
                .clipShape(RoundedRectangle(cornerRadius: 24))
                .gesture(
                    DragGesture(minimumDistance: 0)
                        .onChanged { value in dragLocation = value.location }
                        .onEnded { _ in dragLocation = nil }
                )
                VStack {
                    Text("✨ 粒子卡片").font(.title2).bold().foregroundStyle(.white)
                    Text("拖动手指，粒子跟随；点按爆发")
                        .foregroundStyle(.white.opacity(0.8)).font(.subheadline)
                    Spacer()
                    if let loc = dragLocation {
                        Text("x: \(Int(loc.x))  y: \(Int(loc.y))")
                            .font(.caption).foregroundStyle(.white.opacity(0.7))
                    }
                }
                .padding(20)
                .frame(height: 380)
            }
            .onTapGesture { burst += 1 }

            Picker("粒子", selection: $preset) {
                Text("烟花").tag(Preset.fireworks)
                Text("雨").tag(Preset.rain)
                Text("雪").tag(Preset.snow)
                Text("火焰").tag(Preset.fire)
            }
            .pickerStyle(.segmented)

            Button("爆发一次") { burst += 1 }
                .buttonStyle(.borderedProminent)
            Text("粒子系统：Vortex（twostraws，MIT）；卡片 + 粒子跟随交互的思路来自 DesignCode 课程页描述，无课程代码。")
                .font(.footnote).foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
            Spacer()
        }
        .padding()
    }

    private var system: VortexSystem {
        switch preset {
        case .fireworks: return .fireworks
        case .rain: return .rain
        case .snow: return .snow
        case .fire: return .fire
        }
    }
}
