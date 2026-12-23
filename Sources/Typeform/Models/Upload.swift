#if canImport(FoundationEssentials)
import FoundationEssentials
#else
import Foundation
#endif

public struct Upload: Hashable, Codable, Sendable {

    public enum Path: String, Hashable, Identifiable, Codable, Sendable {
        #if !os(visionOS)
        case camera
        #endif
        case photoLibrary
        case documents

        public var id: String { rawValue }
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
