import SwiftUI
import WebKit

@main
struct FolioApp: App {
    var body: some Scene {
        WindowGroup {
            FolioWebView()
                .background(Color(red: 247/255, green: 246/255, blue: 243/255).ignoresSafeArea())
        }
    }
}

struct FolioWebView: UIViewRepresentable {
    func makeUIView(context: Context) -> WKWebView {
        let config = WKWebViewConfiguration()
        config.preferences.setValue(true, forKey: "allowFileAccessFromFileURLs")
        config.setValue(true, forKey: "allowUniversalAccessFromFileURLs")
        config.allowsInlineMediaPlayback = true

        let webView = WKWebView(frame: .zero, configuration: config)
        webView.isOpaque = false
        webView.backgroundColor = UIColor(red: 247/255, green: 246/255, blue: 243/255, alpha: 1.0)
        webView.scrollView.bounces = true

        if let htmlURL = Bundle.main.url(forResource: "index", withExtension: "html") {
            webView.loadFileURL(htmlURL, allowingReadAccessTo: htmlURL.deletingLastPathComponent())
        }
        return webView
    }

    func updateUIView(_ uiView: WKWebView, context: Context) {}
}
