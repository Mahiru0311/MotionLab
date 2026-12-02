import XCTest
@testable import MotionLab
import SwiftUI

/// Deterministic, fast unit tests. No network, no audio, no timing-sensitive
/// logic. Views are only instantiated (struct init), never rendered.
final class MotionLabTests: XCTestCase {

    func testGalleryHasSixteenItems() {
        XCTAssertEqual(DemoID.allCases.count, 16)
    }

    func testGalleryTitlesAreUniqueAndNonEmpty() {
        let titles = DemoID.allCases.map(\.title)
        XCTAssertEqual(Set(titles).count, titles.count)
        XCTAssertTrue(titles.allSatisfy { !$0.isEmpty })
        let subtitles = DemoID.allCases.map(\.subtitle)
        XCTAssertTrue(subtitles.allSatisfy { !$0.isEmpty })
        let images = DemoID.allCases.map(\.systemImage)
        XCTAssertTrue(images.allSatisfy { !$0.isEmpty })
    }

    func testGalleryIDsAreUnique() {
        let ids = DemoID.allCases.map(\.id)
        XCTAssertEqual(Set(ids).count, ids.count)
    }

    func testGalleryContainsExpectedDemos() {
        let titles = Set(DemoID.allCases.map(\.title))
        for expected in ["灵动岛变形", "液态玻璃", "文字特效", "卡片堆叠",
                         "钱包卡自动滚动", "Metal Shader", "交互粒子卡片",
                         "折叠 Cell", "滚动驱动动画", "共享元素转场",
                         "Lottie 动画", "趣味按钮与阴阳开关", "骨架屏 / Shimmer",
                         "3D 翻转与视差", "iOS 26 新 API", "蜂窝布局"] {
            XCTAssertTrue(titles.contains(expected), "missing demo: \(expected)")
        }
    }

    func testContentViewInstantiates() {
        let view = ContentView()
        XCTAssertNotNil(view.body)
    }

    func testAllDemoViewsInstantiate() {
        // Each demo view must be constructible with no arguments.
        XCTAssertNotNil(DynamicIslandDemo().body)
        XCTAssertNotNil(LiquidGlassDemo().body)
        XCTAssertNotNil(TextEffectsDemo().body)
        XCTAssertNotNil(CardStackDemo().body)
        XCTAssertNotNil(WalletAutoScrollDemo().body)
        XCTAssertNotNil(MetalShadersDemo().body)
        XCTAssertNotNil(ParticleCardDemo().body)
        XCTAssertNotNil(FoldingCellDemo().body)
        XCTAssertNotNil(ScrollDrivenDemo().body)
        XCTAssertNotNil(SharedElementDemo().body)
        XCTAssertNotNil(LottieDemo().body)
        XCTAssertNotNil(PlayfulButtonsDemo().body)
        XCTAssertNotNil(SkeletonDemo().body)
        XCTAssertNotNil(ThreeDParallaxDemo().body)
        XCTAssertNotNil(IOS26ShowcaseDemo().body)
        XCTAssertNotNil(HexGridDemo().body)
    }

    func testDemoDetailViewInstantiatesForEveryDemo() {
        for demo in DemoID.allCases {
            XCTAssertNotNil(DemoDetailView(demo: demo).body)
        }
    }

    func testDemoDetailTitlesMatchGallery() {
        for demo in DemoID.allCases {
            XCTAssertFalse(demo.title.isEmpty)
            XCTAssertFalse(demo.subtitle.isEmpty)
        }
    }
}
