import SwiftUI

struct WebPageView: View {
    @Binding var page: SitePage

    var body: some View {
        WebView(page: page, currentPage: $page)
            .ignoresSafeArea(edges: .bottom)
    }
}