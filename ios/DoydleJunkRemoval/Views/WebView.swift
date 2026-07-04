import SwiftUI
import WebKit

struct WebView: UIViewRepresentable {
    let page: SitePage
    @Binding var currentPage: SitePage

    func makeCoordinator() -> Coordinator {
        Coordinator(currentPage: $currentPage)
    }

    func makeUIView(context: Context) -> WKWebView {
        let configuration = WKWebViewConfiguration()
        let script = WKUserScript(
            source: Self.mobileStyles,
            injectionTime: .atDocumentEnd,
            forMainFrameOnly: true
        )
        configuration.userContentController.addUserScript(script)

        let webView = WKWebView(frame: .zero, configuration: configuration)
        webView.navigationDelegate = context.coordinator
        webView.scrollView.contentInsetAdjustmentBehavior = .never
        webView.isOpaque = false
        webView.backgroundColor = .clear
        context.coordinator.webView = webView
        context.coordinator.load(page)
        return webView
    }

    func updateUIView(_ webView: WKWebView, context: Context) {
        if context.coordinator.loadedPage != page {
            context.coordinator.load(page)
        }
    }

    final class Coordinator: NSObject, WKNavigationDelegate {
        @Binding var currentPage: SitePage
        weak var webView: WKWebView?
        var loadedPage: SitePage?

        init(currentPage: Binding<SitePage>) {
            _currentPage = currentPage
        }

        func load(_ page: SitePage) {
            guard let webView,
                  let webRoot = Bundle.main.url(forResource: "Web", withExtension: nil),
                  let fileURL = Bundle.main.url(
                    forResource: page.rawValue,
                    withExtension: "html",
                    subdirectory: "Web"
                  ) else {
                return
            }

            loadedPage = page
            webView.loadFileURL(fileURL, allowingReadAccessTo: webRoot)
        }

        func webView(
            _ webView: WKWebView,
            decidePolicyFor navigationAction: WKNavigationAction,
            decisionHandler: @escaping (WKNavigationActionPolicy) -> Void
        ) {
            guard let url = navigationAction.request.url else {
                decisionHandler(.allow)
                return
            }

            let scheme = url.scheme?.lowercased() ?? ""

            if scheme == "tel" || scheme == "mailto" {
                UIApplication.shared.open(url)
                decisionHandler(.cancel)
                return
            }

            if navigationAction.navigationType == .linkActivated,
               url.isFileURL,
               let page = SitePage.from(path: url.lastPathComponent) {
                currentPage = page
                decisionHandler(.cancel)
                return
            }

            if scheme == "http" || scheme == "https" {
                UIApplication.shared.open(url)
                decisionHandler(.cancel)
                return
            }

            decisionHandler(.allow)
        }
    }

    private static let mobileStyles = """
    const style = document.createElement('style');
    style.textContent = `
      .nav, footer { display: none !important; }
      .hero, .page-header { min-height: auto !important; }
      .hero-content, .page-header-content { padding-top: 1rem !important; }
      .section { padding-left: 1rem !important; padding-right: 1rem !important; }
      .cards, .client-sections, .steps, .stats { grid-template-columns: 1fr !important; }
      .nav-links { display: none !important; }
      body { -webkit-text-size-adjust: 100%; }
    `;
    document.head.appendChild(style);
    """
}