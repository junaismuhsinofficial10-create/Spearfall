import SwiftUI
import WebKit

@main
struct SpearfallApp: App {
    var body: some Scene {
        WindowGroup {
            ZStack {
                Color(red: 0.07, green: 0.055, blue: 0.12).ignoresSafeArea()
                // The top stays inside the safe area so the Dynamic Island never covers the score.
                GameView().ignoresSafeArea(edges: .bottom)
            }
            .statusBarHidden()
            .persistentSystemOverlays(.hidden)
            .defersSystemGestures(on: .all)
        }
    }
}

struct GameView: UIViewRepresentable {
    func makeUIView(context: Context) -> WKWebView {
        let view = WKWebView()
        view.scrollView.isScrollEnabled = false
        view.scrollView.contentInsetAdjustmentBehavior = .never
        view.isOpaque = false
        view.backgroundColor = .clear
        if let url = Bundle.main.url(forResource: "game", withExtension: "html") {
            view.loadFileURL(url, allowingReadAccessTo: url.deletingLastPathComponent())
        }
        return view
    }
    func updateUIView(_ view: WKWebView, context: Context) {}
}
