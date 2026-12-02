import SwiftUI

/// 13. 骨架屏 / Shimmer — SkeletonView 是 UIKit 体系，不 LINK；
/// SwiftUI 原生 .redacted(reason: .placeholder) + 自写 shimmer。
/// Shimmer shader 按 SwiftMotion (MIT) 的 ShimmerEffect.metal 原文件抄入，
/// 见 Shaders/ShimmerEffect.metal（保留原注释与版权归属）。
struct SkeletonDemo: View {
    @State private var loaded = false
    @State private var time = 0.0

    private let timer = Timer.publish(every: 0.05, on: .main, in: .common).autoconnect()

    var body: some View {
        VStack(spacing: 20) {
            Toggle("已加载", isOn: $loaded)
                .padding(.horizontal, 40)

            VStack(spacing: 16) {
                ForEach(0..<3) { i in
                    HStack(spacing: 12) {
                        Circle()
                            .fill(.gray.opacity(0.3))
                            .frame(width: 48, height: 48)
                        VStack(alignment: .leading, spacing: 6) {
                            Text(loaded ? ["仙逆", "请回答1988", "晴天"][i] : "标题占位")
                                .font(.headline)
                            Text(loaded ? ["第 165 集 · 已更新", "第 12 集 · 经典重温", "周杰伦 · 2003"][i] : "副标题占位文字")
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                        }
                        Spacer()
                    }
                    .padding()
                    .background(Color(.secondarySystemBackground), in: RoundedRectangle(cornerRadius: 16))
                    .redacted(reason: loaded ? [] : .placeholder)
                    .colorEffect(
                        ShaderLibrary.shimmerEffect(
                            .float(Float(time)), .float(0.6), .float(0.18)))
                }
            }
            .animation(.easeInOut(duration: 0.4), value: loaded)

            Text("未加载时用 .redacted 占位 + ShimmerEffect.metal 的斜向光带扫过；加载后恢复真实内容。SkeletonView（UIKit）不接入。")
                .font(.footnote).foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
            Spacer()
        }
        .padding()
        .onReceive(timer) { _ in time += 0.05 }
    }
}
