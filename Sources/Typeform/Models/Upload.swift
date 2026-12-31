#if canImport(FoundationEssentials)
import FoundationEssentials
#else
import Foundation
#endif

public struct Upload: Hashable, Codable, Sendable {

    public struct Path: Hashable, Sendable, ExpressibleByStringLiteral, Identifiable, Codable {
        public let rawValue: String

        public init(stringLiteral value: StringLiteralType) {
            rawValue = value
        }

        public init(from decoder: any Decoder) throws {
            let container = try decoder.singleValueContainer()
            rawValue = try container.decode(String.self)
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.singleValueContainer()
            try container.encode(rawValue)
        }

        public var id: String { rawValue }

        #if !os(visionOS)
        public static let camera: Path = "camera"
        #endif
        public static let photoLibrary: Path = "photoLibrary"
        public static let documents: Path = "documents"
    }

    public let bytes: Data
    public let path: Path
    public let mimeType: String
    public let fileName: String

    public init(
        bytes: Data = Data(),
        path: Path = .photoLibrary,
        mimeType: String = "",
        fileName: String = "",
    ) {
        self.bytes = bytes
        self.path = path
        self.mimeType = mimeType
        self.fileName = fileName
    }
}
