import SwiftUI

struct ContentView: View {
    @State private var selectedTab: AppTab = .home
    @State private var activePage: SitePage = .home
    @State private var showMoreMenu = false

    var body: some View {
        TabView(selection: $selectedTab) {
            pageTab(tab: .home, icon: "house.fill", label: "Home")
            ServicesView(selectedTab: $selectedTab, activePage: $activePage)
                .tabItem { Label("Services", systemImage: "shippingbox.fill") }
                .tag(AppTab.services)
            bookTab
            browseTab
        }
        .tint(AppTheme.green)
        .sheet(isPresented: $showMoreMenu) {
            MoreMenuView(activePage: $activePage)
                .onDisappear { selectedTab = .browse }
        }
        .onChange(of: selectedTab) { _, tab in
            switch tab {
            case .home:
                activePage = .home
            case .book:
                activePage = .booking
            case .services, .browse:
                break
            }
        }
    }

    private var browseTab: some View {
        NavigationStack {
            pageContent
                .toolbar {
                    ToolbarItem(placement: .topBarLeading) {
                        Button { showMoreMenu = true } label: {
                            Image(systemName: "line.3.horizontal")
                        }
                    }
                }
        }
        .tabItem { Label("Browse", systemImage: "doc.text.fill") }
        .tag(AppTab.browse)
    }

    private var bookTab: some View {
        BookingFlowView()
            .tabItem { Label("Book", systemImage: "calendar.badge.plus") }
            .tag(AppTab.book)
    }

    @ViewBuilder
    private func pageTab(tab: AppTab, icon: String, label: String) -> some View {
        NavigationStack {
            pageContent
        }
        .tabItem { Label(label, systemImage: icon) }
        .tag(tab)
    }

    private var pageContent: some View {
        WebPageView(page: $activePage)
            .navigationTitle(activePage.title)
            .navigationBarTitleDisplayMode(.inline)
            .toolbarBackground(AppTheme.green, for: .navigationBar)
            .toolbarBackground(.visible, for: .navigationBar)
            .toolbarColorScheme(.dark, for: .navigationBar)
            .toolbar {
                ToolbarItemGroup(placement: .topBarTrailing) {
                    Link(destination: URL(string: "tel:5558675309")!) {
                        Image(systemName: "phone.fill")
                    }
                    Link(destination: URL(string: "mailto:hello@doydlejunk.com")!) {
                        Image(systemName: "envelope.fill")
                    }
                }
            }
    }
}