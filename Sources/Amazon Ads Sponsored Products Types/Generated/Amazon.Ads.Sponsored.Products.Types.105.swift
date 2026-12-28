import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoExtension: Hashable, Sendable, JSON.Coded {
        @Named("videoType")
        public let videoType: Amazon.Ads.Sponsored.Products.VideoExtension.VideoType
        @Named("renderedAssetId")
        public var renderedAssetId: String?
        @Named("renderedCoverImageUrl")
        public var renderedCoverImageUrl: String?

        public init(renderedAssetId: String? = nil, renderedCoverImageUrl: String? = nil) {
            self.renderedAssetId = renderedAssetId
            self.renderedCoverImageUrl = renderedCoverImageUrl
            self.videoType = .spotlight
        }

        private init(videoType: Amazon.Ads.Sponsored.Products.VideoExtension.VideoType, renderedAssetId: String?, renderedCoverImageUrl: String?) {
            self.videoType = videoType
            self.renderedAssetId = renderedAssetId
            self.renderedCoverImageUrl = renderedCoverImageUrl
        }
    }
}

extension Amazon.Ads.Sponsored.Products.VideoExtension.VideoType {
    public var description: String { rawValue }
}

extension Amazon.Ads.Sponsored.Products.VideoExtension {
    public enum VideoType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case spotlight = "SPOTLIGHT"
    }
}
