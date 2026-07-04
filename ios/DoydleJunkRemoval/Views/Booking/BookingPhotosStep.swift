import SwiftUI
import UIKit

struct BookingPhotosStep: View {
    @Bindable var viewModel: BookingViewModel
    @State private var showCamera = false

    private var remainingSlots: Int {
        BookingDraft.maxPhotos - viewModel.draft.photos.count
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                VStack(alignment: .leading, spacing: 8) {
                    Label("Photo your junk", systemImage: "camera.fill")
                        .font(.title3.weight(.semibold))
                        .foregroundStyle(AppTheme.green)

                    Text("Take photos of everything to be removed so our crew knows exactly what to take — and what to leave.")
                        .font(.subheadline)
                        .foregroundStyle(AppTheme.secondaryText)
                }

                if viewModel.draft.photos.isEmpty {
                    ContentUnavailableView {
                        Label("No Photos Yet", systemImage: "photo.badge.plus")
                    } description: {
                        Text("Add at least one photo before continuing.")
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 24)
                } else {
                    JunkPhotoGrid(photos: viewModel.draft.photos) { index in
                        viewModel.removePhoto(at: index)
                    }

                    Text("\(viewModel.draft.photos.count) of \(BookingDraft.maxPhotos) photos")
                        .font(.caption)
                        .foregroundStyle(AppTheme.secondaryText)
                }

                if remainingSlots > 0 {
                    VStack(spacing: 12) {
                        if UIImagePickerController.isSourceTypeAvailable(.camera) {
                            Button {
                                showCamera = true
                            } label: {
                                Label("Take Photo", systemImage: "camera")
                                    .font(.subheadline.weight(.semibold))
                                    .frame(maxWidth: .infinity)
                                    .padding(.vertical, 12)
                            }
                            .buttonStyle(.borderedProminent)
                            .tint(AppTheme.green)
                        }

                        PhotoPickerButton(maxSelection: remainingSlots) { images in
                            viewModel.addPhotos(images)
                        }
                    }
                }
            }
            .padding()
        }
        .background(AppTheme.background)
        .fullScreenCover(isPresented: $showCamera) {
            CameraCaptureView { image in
                viewModel.addPhotos([image])
            }
            .ignoresSafeArea()
        }
    }
}