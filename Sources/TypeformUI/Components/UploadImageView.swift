#if canImport(SwiftUI)
import SwiftUI
import Typeform
import TypeformPreview

struct UploadImageView: View {

    var upload: Upload
    var removeAction: () -> Void = {}

    @Environment(\.radioConfiguration) private var radio
    @Environment(\.typographyConfiguration) private var typography
    @Environment(\.uploadConfiguration) private var uploadConfiguration

    private let padding = EdgeInsets(top: 8.0, leading: 8.0, bottom: 8.0, trailing: 8.0)

    var body: some View {
        VStack(alignment: .leading) {
            ZStack(alignment: .topTrailing) {
                #if canImport(UIKit)
                if let image = UIImage(data: upload.bytes) {
                    Image(uiImage: image)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .clipShape(
                            RoundedRectangle(cornerRadius: uploadConfiguration.imageRadius),
                        )
                        .padding(padding)
                } else {
                    UploadPlaceholderView(
                        padding: padding,
                    )
                }
                #elseif canImport(AppKit)
                if let image = NSImage(data: upload.bytes) {
                    Image(nsImage: image)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .clipShape(
                            RoundedRectangle(cornerRadius: uploadConfiguration.imageRadius),
                        )
                        .padding(padding)
                } else {
                    UploadPlaceholderView(
                        padding: padding,
                    )
                }
                #endif

                Button {
                    removeAction()
                } label: {
                    Label("Remove", systemImage: "x.circle.fill")
                        .labelStyle(.iconOnly)
                        .background(radio.theme.selectedBackgroundColor)
                        .foregroundStyle(radio.theme.selectedForegroundColor)
                        .clipShape(Circle())
                }
                .buttonStyle(.plain)
            }
            .frame(maxWidth: uploadConfiguration.imageMaxWidth)

            Text(upload.fileName)
                .font(typography.captionFont)
                .foregroundStyle(typography.captionColor)
                .padding(.leading, padding.leading)
        }
    }
}

struct UploadPlaceholderView: View {

    var padding: EdgeInsets

    @Environment(\.uploadConfiguration) private var upload

    private var glyphWidth: CGFloat {
        if let width = upload.imageMaxWidth {
            width * 0.3
        } else {
            60
        }
    }

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: upload.imageRadius)
                .aspectRatio(contentMode: .fit)
                .foregroundStyle(upload.placeholderBackgroundColor)
                .padding(padding)

            Image(systemName: "doc.on.clipboard")
                .resizable()
                .aspectRatio(contentMode: .fit)
                .foregroundStyle(upload.placeholderForegroundColor)
                .frame(width: glyphWidth)
        }
    }
}

#Preview("Upload Image") {
    UploadImageView(
        upload: Upload(
            bytes: Data(),
            path: .photoLibrary,
            mimeType: "image/jpeg",
            fileName: "IMG_1234567890.jpg",
        ),
    )
}
#endif
