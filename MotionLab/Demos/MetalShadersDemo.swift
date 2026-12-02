import SwiftUI

/// 6. Metal Shader — metallurgy (MIT) 的 Posterize / Bloom 按原文件抄入
/// Shaders/Posterize.metal、Shaders/Bloom.metal（保留原注释与版权归属，见
/// ThirdPartyNotices）；TV Static / VHS / 波纹 / 色散为自写 shader，函数名
/// 唯一，避免与抄入文件重名。注意：metallurgy 里根本没有 Burn / Ripple /
/// Aurora，Burn 在 SwiftMotion 里，本项不声称它们来自 metallurgy。
struct MetalShadersDemo: View {
    enum ShaderKind: String, CaseIterable {
        case posterize, tvStatic, vhs, bloom, wave, chromatic
    }

    @State private var kind: ShaderKind = .posterize
    @State private var strength: Double = 0.6
    @State private var time = 0.0

    private let timer = Timer.publish(every: 0.03, on: .main, in: .common).autoconnect()

    var body: some View {
        VStack(spacing: 20) {
            ZStack {
                LinearGradient(colors: [.blue, .purple, .pink, .orange],
                               startPoint: .topLeading, endPoint: .bottomTrailing)
                VStack {
                    Image(systemName: "mountain.2.fill")
                        .font(.system(size: 64)).foregroundStyle(.white.opacity(0.9))
                    Text("Metal Shader").font(.title).bold().foregroundStyle(.white)
                    Text("参数可调 · 实时渲染").foregroundStyle(.white.opacity(0.8))
                }
            }
            .frame(height: 260)
            .clipShape(RoundedRectangle(cornerRadius: 20))
            .modifier(ShaderModifier(kind: kind, strength: strength, time: time))

            Picker("Shader", selection: $kind) {
                Text("Posterize").tag(ShaderKind.posterize)
                Text("TV Static").tag(ShaderKind.tvStatic)
                Text("VHS").tag(ShaderKind.vhs)
                Text("Bloom").tag(ShaderKind.bloom)
                Text("Wave").tag(ShaderKind.wave)
                Text("色散").tag(ShaderKind.chromatic)
            }
            .pickerStyle(.segmented)

            HStack {
                Text("强度")
                Slider(value: $strength, in: 0...1)
                Text(String(format: "%.2f", strength)).monospacedDigit()
            }

            Text(description)
                .font(.footnote).foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
            Spacer()
        }
        .padding()
        .onReceive(timer) { _ in time += 0.03 }
    }

    private var description: String {
        switch kind {
        case .posterize: return "Posterize：metallurgy 原文件，色阶量化。"
        case .tvStatic: return "TV Static：自写噪点 shader，metallurgy 同名效果的思路。"
        case .vhs: return "VHS：自写 tracking 条纹 + 噪点，metallurgy 同名效果的思路。"
        case .bloom: return "Bloom：metallurgy 原文件，提亮泛光。"
        case .wave: return "Wave：自写正弦波纹扭曲。"
        case .chromatic: return "色散：自写 RGB 通道分离。"
        }
    }
}

private struct ShaderModifier: ViewModifier {
    let kind: MetalShadersDemo.ShaderKind
    let strength: Double
    let time: Double

    func body(content: Content) -> some View {
        switch kind {
        case .posterize:
            content.layerEffect(
                ShaderLibrary.posterize(.float(Float(strength))),
                maxSampleOffset: .zero)
        case .tvStatic:
            content.colorEffect(
                ShaderLibrary.mlStaticNoise(
                    .float(Float(time)), .float(Float(strength))))
        case .vhs:
            content.layerEffect(
                ShaderLibrary.mlVHS(
                    .float(Float(time)), .float(Float(strength))),
                maxSampleOffset: CGSize(width: 8, height: 8))
        case .bloom:
            content.colorEffect(ShaderLibrary.bloom(.float(Float(strength))))
        case .wave:
            content.layerEffect(
                ShaderLibrary.mlWave(
                    .float(Float(time)), .float(Float(strength))),
                maxSampleOffset: CGSize(width: 20, height: 20))
        case .chromatic:
            content.layerEffect(
                ShaderLibrary.mlChromatic(.float(Float(strength))),
                maxSampleOffset: CGSize(width: 12, height: 12))
        }
    }
}
