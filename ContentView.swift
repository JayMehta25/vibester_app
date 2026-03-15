import SwiftUI
import WebKit

struct WebView: UIViewRepresentable {
    let url: String
    
    func makeUIView(context: Context) -> WKWebView {
        let webview = WKWebView()
        if let url = URL(string: url) {
            webview.load(URLRequest(url: url))
        }
        return webview
    }
    
    func updateUIView(_ uiView: WKWebView, context: Context) {}
}

struct ContentView: View {
    var body: some View {
        WebView(url: "https://vibester.me")
            .edgesIgnoringSafeArea(.all)
    }
} 
