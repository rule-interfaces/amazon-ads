import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateVideo: Hashable, Sendable, JSON.Coded {
        @Named("assetId")
        public var assetId: String
        @Named("assetVersion")
        public var assetVersion: String
        public var description: String?
        public var headline: String?

        public init(assetId: String, assetVersion: String, description: String? = nil, headline: String? = nil) {
            self.assetId = assetId
            self.assetVersion = assetVersion
            self.description = description
            self.headline = headline
        }
    }
}
