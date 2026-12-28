#if canImport(SwiftUI) && !os(watchOS) && !os(tvOS)
import SwiftUI
import Typeform
import TypeformPreview
import UniformTypeIdentifiers

struct FileUploadView: View {

    var value: Binding<ResponseValue?>
    var properties: FileUpload

    @State private var upload: Upload?
    @State private var path: Upload.Path?
    @State private var error: (any Error)?

    @Environment(\.localizationConfiguration) private var localization
    @Environment(\.presentationConfiguration) private var presentation

    var body: some View {
        VStack(spacing: presentation.contentVerticalSpacing) {
            if let upload {
                UploadImageView(
                    upload: upload,
                ) {
                    self.upload = nil
                }
            } else {
                #if canImport(UIKit)
                Menu {
                    #if !os(visionOS)
                    Button {
                        path = .camera
                    } label: {
                        Label(localization.uploadCamera, systemImage: "camera")
                    }
                    #endif
                    Button {
                        path = .photoLibrary
                    } label: {
                        Label(localization.uploadPhotoLibrary, systemImage: "photo")
                    }
                    Button {
                        path = .documents
                    } label: {
                        Label(localization.uploadDocument, systemImage: "folder")
                    }
                } label: {
                    Label(localization.uploadAction, systemImage: "plus")
                        .labelStyle(UploadLabelStyle())
                }
                .buttonStyle(.plain)
                #elseif canImport(AppKit) && !targetEnvironment(macCatalyst)
                Button {
                    selectFile()
                } label: {
                    Label(localization.uploadAction, systemImage: "plus")
                        .labelStyle(UploadLabelStyle())
                }
                .buttonStyle(.plain)
                #else
                Text("Unsupported Platform")
                #endif
            }

            if let error {
                Text(error.localizedDescription)
            }
        }
        #if canImport(UIKit)
        .sheet(item: $path) { uploadPath in
            UploadPickerView(path: uploadPath) { result in
                handlePickerResult(result)
            }
        }
        #endif
        .task {
            switch value.wrappedValue {
            case .upload(let value):
                upload = value
            default:
                upload = nil
            }
        }
        .onChange(of: upload) { newValue in
            if let newValue {
                value.wrappedValue = .upload(newValue)
            } else {
                value.wrappedValue = nil
            }
        }
    }

    private func handlePickerResult(_ result: Result<Upload, any Error>?) {
        path = nil

        switch result {
        case .success(let value):
            upload = value
            error = nil
        case .failure(let failure):
            upload = nil
            error = failure
        case nil:
            upload = nil
            error = nil
        }
    }

    #if canImport(AppKit) && !targetEnvironment(macCatalyst)
    private func selectFile() {
        let panel = NSOpenPanel()
        panel.allowsMultipleSelection = false
        panel.canChooseDirectories = false
        panel.canChooseFiles = true
        panel.allowedContentTypes = [
            .pdf,
            .jpeg,
            .png,
            .heic,
            .heif,
        ]

        guard case .OK = panel.runModal() else {
            return
        }

        guard let url = panel.url else {
            return
        }

        guard let bytes = try? Data(contentsOf: url) else {
            handlePickerResult(.failure(TypeformError.fileUploadData))
            return
        }

        guard let resourceValues = try? url.resourceValues(forKeys: [.contentTypeKey, .nameKey]) else {
            handlePickerResult(.failure(TypeformError.fileUploadData))
            return
        }

        let uniformType = resourceValues.contentType ?? .fileURL
        let mimeType = uniformType.preferredMIMEType ?? "application/octet-stream"
        let fileName = resourceValues.name ?? "New Document\(uniformType.preferredFilenameExtension ?? "")"

        let upload = Upload(
            bytes: bytes,
            path: .documents,
            mimeType: mimeType,
            fileName: fileName,
        )

        handlePickerResult(.success(upload))
    }
    #endif
}

@available(macOS 14.0, iOS 17.0, *)
#Preview {
    @Previewable @State var value: ResponseValue?
    FileUploadView(
        value: $value,
        properties: FileUpload(description: nil),
    )
}
#endif
