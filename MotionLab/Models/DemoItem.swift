import Foundation

/// The 16 demos in the gallery, in gallery order.
public enum DemoID: String, CaseIterable, Identifiable {
    case dynamicIsland
    case liquidGlass
    case textEffects
    case cardStack
    case walletAutoScroll
    case metalShaders
    case particleCard
    case foldingCell
    case scrollDriven
    case sharedElement
    case lottie
    case playfulButtons
    case skeleton
    case threeDParallax
    case ios26Showcase
    case hexGrid

    public var id: String { rawValue }

    public var title: String {
        switch self {
        case .dynamicIsland: return "灵动岛变形"
        case .liquidGlass: return "液态玻璃"
        case .textEffects: return "文字特效"
        case .cardStack: return "卡片堆叠"
        case .walletAutoScroll: return "钱包卡自动滚动"
        case .metalShaders: return "Metal Shader"
        case .particleCard: return "交互粒子卡片"
        case .foldingCell: return "折叠 Cell"
        case .scrollDriven: return "滚动驱动动画"
        case .sharedElement: return "共享元素转场"
        case .lottie: return "Lottie 动画"
        case .playfulButtons: return "趣味按钮与阴阳开关"
        case .skeleton: return "骨架屏 / Shimmer"
        case .threeDParallax: return "3D 翻转与视差"
        case .ios26Showcase: return "iOS 26 新 API"
        case .hexGrid: return "蜂窝布局"
        }
    }

    public var subtitle: String {
        switch self {
        case .dynamicIsland: return "黑色胶囊 + 弹簧形变，音乐 / 来电 / 计时 / 充电"
        case .liquidGlass: return "iOS 26 原生 glassEffect，合体与变形"
        case .textEffects: return "Liquid / Glitch / 磁吸 / 打字机 / Symbol Effects"
        case .cardStack: return "左右滑动卡堆 + Cards Swap 轮换"
        case .walletAutoScroll: return "钱包卡片自动轮播，点按展开"
        case .metalShaders: return "Posterize / TV Static / VHS / Bloom，参数可调"
        case .particleCard: return "Vortex 粒子跟随手指，点按爆发"
        case .foldingCell: return "rotation3DEffect 折叠展开"
        case .scrollDriven: return "弹簧、橡皮筋、动量、加速暂停"
        case .sharedElement: return "matchedGeometryEffect + navigationTransition"
        case .lottie: return "lottie-ios 播放 bundled JSON 动画"
        case .playfulButtons: return "Duolingo 3D / 果冻 / 磁吸 / 液体填充 / 阴阳开关"
        case .skeleton: return "原生 redacted 占位 + 自写 shimmer"
        case .threeDParallax: return "3D 旋转、视差、色散、噪点溶解、半调"
        case .ios26Showcase: return "iOS 26 Showcase：Glass / Symbol / 3D 图表"
        case .hexGrid: return "HexGrid 蜂窝排布，点按缩放聚焦"
        }
    }

    public var systemImage: String {
        switch self {
        case .dynamicIsland: return "capsule.fill"
        case .liquidGlass: return "drop.halffull"
        case .textEffects: return "textformat"
        case .cardStack: return "square.stack.3d.up"
        case .walletAutoScroll: return "creditcard.fill"
        case .metalShaders: return "wand.and.stars"
        case .particleCard: return "sparkles"
        case .foldingCell: return "chevron.down.square"
        case .scrollDriven: return "scroll.fill"
        case .sharedElement: return "rectangle.expand.vertical"
        case .lottie: return "play.circle.fill"
        case .playfulButtons: return "button.programmable"
        case .skeleton: return "rectangle.dashed"
        case .threeDParallax: return "cube.fill"
        case .ios26Showcase: return "apple.logo"
        case .hexGrid: return "hexagon.fill"
        }
    }
}
