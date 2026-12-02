import SwiftUI

/// 2. 液态玻璃 — iOS 26 原生 glassEffect / GlassEffectContainer / glassEffectID /
/// glassEffectUnion 自写演示。awesome-liquid-glass 无 license，只能看效果、自己重写。
struct LiquidGlassDemo: View {
    @Namespace private var glassNamespace
    @State private var merged = false
    @State private var selectedTab = 0
    @State private var sliderValue = 0.5

    var body: some View {
        ScrollView {
            VStack(spacing: 28) {
                Text("原生 Liquid Glass（iOS 26）")
                    .font(.headline)

                // Merging / morphing glass pills.
                GlassEffectContainer(spacing: 8) {
                    HStack(spacing: merged ? -12 : 16) {
                        Circle()
                            .fill(.blue.gradient)
                            .frame(width: 64, height: 64)
                            .glassEffect(.regular.tint(.blue.opacity(0.3)), in: .circle)
                            .glassEffectID("a", in: glassNamespace)
                        Circle()
                            .fill(.pink.gradient)
                            .frame(width: 64, height: 64)
                            .glassEffect(.regular.tint(.pink.opacity(0.3)), in: .circle)
                            .glassEffectID("b", in: glassNamespace)
                        Circle()
                            .fill(.orange.gradient)
                            .frame(width: 64, height: 64)
                            .glassEffect(.regular.tint(.orange.opacity(0.3)), in: .circle)
                            .glassEffectID("c", in: glassNamespace)
                    }
                    .glassEffectUnion(id: merged ? "merged" : nil, namespace: glassNamespace)
                }
                .animation(.spring(response: 0.5, dampingFraction: 0.7), value: merged)
                Button(merged ? "分开" : "合体") { merged.toggle() }
                    .buttonStyle(.glass)

                // Glass variants.
                HStack(spacing: 16) {
                    RoundedRectangle(cornerRadius: 16)
                        .fill(.red.gradient).frame(width: 80, height: 80)
                        .glassEffect(.regular, in: .rect(cornerRadius: 16))
                    RoundedRectangle(cornerRadius: 16)
                        .fill(.green.gradient).frame(width: 80, height: 80)
                        .glassEffect(.clear, in: .rect(cornerRadius: 16))
                    RoundedRectangle(cornerRadius: 16)
                        .fill(.purple.gradient).frame(width: 80, height: 80)
                        .glassEffect(.regular.tint(.purple.opacity(0.4)), in: .rect(cornerRadius: 16))
                }

                // Glass slider + buttons.
                VStack(spacing: 16) {
                    Slider(value: $sliderValue)
                        .tint(.blue)
                    HStack(spacing: 12) {
                        Button("普通") {}.buttonStyle(.glass)
                        Button("强调") {}.buttonStyle(.glassProminent)
                        Button(action: {}) {
                            Image(systemName: "play.fill")
                        }
                        .buttonStyle(.glass)
                    }
                }
                .padding()
                .glassEffect(.regular, in: .rect(cornerRadius: 24))

                // Glass tab bar.
                HStack(spacing: 0) {
                    ForEach(0..<3) { i in
                        Button(action: { selectedTab = i }) {
                            Image(systemName: ["house.fill", "magnifyingglass", "person.fill"][i])
                                .frame(maxWidth: .infinity)
                                .foregroundStyle(selectedTab == i ? .primary : .secondary)
                        }
                    }
                }
                .padding(.vertical, 12)
                .glassEffect(.regular, in: .capsule)

                Text("合体用 GlassEffectContainer + glassEffectID + glassEffectUnion；三种玻璃质感为 regular / clear / tint；按钮为 .glass / .glassProminent。")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
            }
            .padding()
        }
    }
}
