import SwiftUI

/// 14. 3D 与视差 — open-swiftui-animations (Unlicense) 的 SlideWith3DYRotation
/// 与 SwiftMotion (MIT) 的 Parallax / Chromatic / NoiseDissolve / Halftone
/// 思路重写；本文件代码全部自写，Metal 部分见 MotionLabShaders.metal。
struct ThreeDParallaxDemo: View {
    enum Mode: String, CaseIterable {
        case rotate, parallax, chromatic, dissolve, halftone
    }

    @State private var mode: Mode = .rotate
    @State private var drag = CGSize.zero
    @State private var dissolve: Double = 0
    @State private var time = 0.0

    private let timer = Timer.publish(every: 0.05, on: .main, in: .common).autoconnect()

    var body: some View {
        VStack(spacing: 20) {
            ZStack {
                RoundedRectangle(cornerRadius: 24)
                    .fill(Color.black)
                    .frame(height: 300)
                demoContent
                    .frame(height: 300)
                    .clipShape(RoundedRectangle(cornerRadius: 24))
            }
            .gesture(
                DragGesture()
                    .onChanged { value in
                        withAnimation(.interactiveSpring()) { drag = value.translation }
                    }
                    .onEnded { _ in
                        withAnimation(.spring(response: 0.5, dampingFraction: 0.6)) {
                            drag = .zero
                        }
                    }
            )

            Picker("模式", selection: $mode) {
                Text("3D 旋转").tag(Mode.rotate)
                Text("视差").tag(Mode.parallax)
                Text("色散").tag(Mode.chromatic)
                Text("溶解").tag(Mode.dissolve)
                Text("半调").tag(Mode.halftone)
            }
            .pickerStyle(.segmented)

            if mode == .dissolve {
                HStack {
                    Text("溶解")
                    Slider(value: $dissolve, in: 0...1)
                }
            }

            Text(hint)
                .font(.footnote).foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
            Spacer()
        }
        .padding()
        .onReceive(timer) { _ in time += 0.05 }
    }

    @ViewBuilder
    private var demoContent: some View {
        switch mode {
        case .rotate:
            VStack {
                Image(systemName: "cube.fill")
                    .font(.system(size: 80)).foregroundStyle(.cyan)
                Text("拖动旋转").foregroundStyle(.white).bold()
            }
            .rotation3DEffect(
                .degrees(Double(drag.width / 4)),
                axis: (x: 0, y: 1, z: 0), perspective: 0.5)
            .rotation3DEffect(
                .degrees(Double(-drag.height / 4)),
                axis: (x: 1, y: 0, z: 0), perspective: 0.5)
        case .parallax:
            ZStack {
                Circle().fill(.blue.opacity(0.5)).frame(width: 220, height: 220)
                    .offset(x: drag.width * 0.12, y: drag.height * 0.12)
                Circle().fill(.pink.opacity(0.6)).frame(width: 150, height: 150)
                    .offset(x: drag.width * 0.3, y: drag.height * 0.3)
                Circle().fill(.yellow.opacity(0.8)).frame(width: 80, height: 80)
                    .offset(x: drag.width * 0.55, y: drag.height * 0.55)
                Text("多层视差").foregroundStyle(.white).bold()
            }
        case .chromatic:
            ZStack {
                Text("CHROMATIC").font(.system(size: 36, weight: .black))
                    .foregroundStyle(.cyan).offset(x: drag.width * 0.08, y: 0)
                Text("CHROMATIC").font(.system(size: 36, weight: .black))
                    .foregroundStyle(.pink).offset(x: -drag.width * 0.08, y: 0)
                Text("CHROMATIC").font(.system(size: 36, weight: .black))
                    .foregroundStyle(.white)
            }
        case .dissolve:
            VStack {
                Image(systemName: "moon.stars.fill")
                    .font(.system(size: 72)).foregroundStyle(.yellow)
                Text("噪点溶解").foregroundStyle(.white).bold()
            }
            .opacity(1 - dissolve * 0.85)
            .scaleEffect(1 - dissolve * 0.25)
            .colorEffect(
                ShaderLibrary.mlDissolve(.float(Float(dissolve))))
        case .halftone:
            VStack {
                Image(systemName: "sun.max.fill")
                    .font(.system(size: 72)).foregroundStyle(.orange)
                Text("半调圆点").foregroundStyle(.white).bold()
            }
            .colorEffect(
                ShaderLibrary.mlHalftone(.float(Float(0.35 + drag.width / 800))))
        }
    }

    private var hint: String {
        switch mode {
        case .rotate: return "3D 旋转：rotation3DEffect，参考 open-swiftui-animations 的 SlideWith3DYRotation（Unlicense）。"
        case .parallax: return "视差：三层圆以不同系数跟随手指，参考 SwiftMotion 的 Parallax（MIT）。"
        case .chromatic: return "色散：拖动时 RGB 通道分离，参考 SwiftMotion 的 Chromatic（MIT）。"
        case .dissolve: return "噪点溶解：阈值溶解 shader，参考 SwiftMotion 的 NoiseDissolve（MIT）。"
        case .halftone: return "半调：圆点印刷 shader，参考 SwiftMotion 的 Halftone（MIT）。"
        }
    }
}
