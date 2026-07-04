import SwiftUI

struct ServicesView: View {
    @Binding var selectedTab: AppTab
    @Binding var activePage: SitePage

    var body: some View {
        NavigationStack {
            List {
                Section("Our Services") {
                    ForEach(SitePage.servicePages) { service in
                        Button {
                            activePage = service
                            selectedTab = .browse
                        } label: {
                            Label(service.title, systemImage: service.tabIcon)
                                .foregroundStyle(AppTheme.text)
                        }
                    }
                }

                Section("Get Started") {
                    quickLink(.estimates, icon: "dollarsign.circle")
                    bookNowLink
                    quickLink(.contact, icon: "envelope")
                }
            }
            .navigationTitle("Services")
            .listStyle(.insetGrouped)
            .scrollContentBackground(.hidden)
            .background(AppTheme.background)
        }
    }

    private var bookNowLink: some View {
        Button {
            selectedTab = .book
        } label: {
            Label(SitePage.booking.title, systemImage: "calendar.badge.plus")
                .foregroundStyle(AppTheme.text)
        }
    }

    @ViewBuilder
    private func quickLink(_ page: SitePage, icon: String) -> some View {
        Button {
            activePage = page
            selectedTab = .browse
        } label: {
            Label(page.title, systemImage: icon)
                .foregroundStyle(AppTheme.text)
        }
    }
}