import SwiftUI

struct MoreMenuView: View {
    @Binding var activePage: SitePage
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            List(SitePage.allCases) { page in
                Button {
                    activePage = page
                    dismiss()
                } label: {
                    Label(page.title, systemImage: page.tabIcon)
                        .foregroundStyle(AppTheme.text)
                }
            }
            .navigationTitle("All Pages")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Done") { dismiss() }
                }
            }
            .listStyle(.insetGrouped)
            .scrollContentBackground(.hidden)
            .background(AppTheme.background)
        }
    }
}