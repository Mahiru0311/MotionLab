import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationStack {
            List(DemoID.allCases) { demo in
                NavigationLink(value: demo) {
                    Label {
                        VStack(alignment: .leading, spacing: 2) {
                            Text(demo.title).font(.headline)
                            Text(demo.subtitle)
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                        }
                    } icon: {
                        Image(systemName: demo.systemImage)
                            .foregroundStyle(.tint)
                    }
                }
            }
            .navigationTitle("MotionLab")
            .navigationDestination(for: DemoID.self) { demo in
                DemoDetailView(demo: demo)
            }
        }
    }
}

struct DemoDetailView: View {
    let demo: DemoID

    var body: some View {
        Group {
            switch demo {
            case .dynamicIsland: DynamicIslandDemo()
            case .liquidGlass: LiquidGlassDemo()
            case .textEffects: TextEffectsDemo()
            case .cardStack: CardStackDemo()
            case .walletAutoScroll: WalletAutoScrollDemo()
            case .metalShaders: MetalShadersDemo()
            case .particleCard: ParticleCardDemo()
            case .foldingCell: FoldingCellDemo()
            case .scrollDriven: ScrollDrivenDemo()
            case .sharedElement: SharedElementDemo()
            case .lottie: LottieDemo()
            case .playfulButtons: PlayfulButtonsDemo()
            case .skeleton: SkeletonDemo()
            case .threeDParallax: ThreeDParallaxDemo()
            case .ios26Showcase: IOS26ShowcaseDemo()
            case .hexGrid: HexGridDemo()
            }
        }
        .navigationTitle(demo.title)
        .navigationBarTitleDisplayMode(.inline)
    }
}
