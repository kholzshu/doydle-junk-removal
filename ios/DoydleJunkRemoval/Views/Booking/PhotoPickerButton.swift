import PhotosUI
import SwiftUI

struct PhotoPickerButton: View {
    let maxSelection: Int
    let onSelection: ([UIImage]) -> Void

    @State private var selectedItems: [PhotosPickerItem] = []

    var body: some View {
        PhotosPicker(
            selection: $selectedItems,
            maxSelectionCount: maxSelection,
            matching: .images
        ) {
            Label("Choose from Library", systemImage: "photo.on.rectangle.angled")
                .font(.subheadline.weight(.semibold))
                .frame(maxWidth: .infinity)
                .padding(.vertical, 12)
        }
        .buttonStyle(.bordered)
        .tint(AppTheme.green)
        .onChange(of: selectedItems) { _, items in
            Task {
                var images: [UIImage] = []
                for item in items {
                    if let data = try? await item.loadTransferable(type: Data.self),
                       let image = UIImage(data: data) {
                        images.append(image)
                    }
                }
                if !images.isEmpty {
                    onSelection(images)
                }
                selectedItems = []
            }
        }
    }
}