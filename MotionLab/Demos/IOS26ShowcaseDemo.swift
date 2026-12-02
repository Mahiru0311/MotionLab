import SwiftUI
import SwiftUIiOS26Showcase

/// 15. iOS 26 新 API — LINK muhittincamdali/SwiftUI-iOS26-Showcase (MIT, SPM)。
/// 嵌入上游的 ShowcaseDemoView（Glass / Symbol / 3D 图表三则），其余 demo
/// 可在上游画廊里看。注意上游限制：Tab bar accessory 需 iOS 26.1+、
/// Foundation Models 需开 Apple Intelligence、WebView 需联网——目标机
/// iOS 27.0.1 满足系统要求，本页只嵌不需要联网与 AI 的三则。
struct IOS26ShowcaseDemo: View {
    enum Pick: String, CaseIterable {
        case glass, morphing, symbol, chart
    }

    @State private var pick: Pick = .glass

    var body: some View {
        VStack(spacing: 12) {
            Picker("Demo", selection: $pick) {
                Text("Glass").tag(Pick.glass)
                Text("Morphing").tag(Pick.morphing)
                Text("Symbol").tag(Pick.symbol)
                Text("3D 图表").tag(Pick.chart)
            }
            .pickerStyle(.segmented)
            .padding(.horizontal)

            ShowcaseDemoView(demo)
                .frame(maxWidth: .infinity, maxHeight: .infinity)

            Text("上游共 16 个 demo（\(ShowcaseCatalog().demos.count) 个在本机平台可用）；本页嵌入 4 则。Tab bar accessory 需 26.1+、Foundation Models 需 Apple Intelligence、WebView 需联网。")
                .font(.footnote).foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal)
        }
    }

    private var demo: ShowcaseDemo {
        switch pick {
        case .glass: return .glassEffect
        case .morphing: return .glassMorphing
        case .symbol: return .symbolDraw
        case .chart: return .chart3D
        }
    }
}
