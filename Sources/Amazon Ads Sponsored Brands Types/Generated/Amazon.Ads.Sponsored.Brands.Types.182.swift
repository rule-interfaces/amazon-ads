import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Image: Hashable, Sendable, JSON.Coded {
        @Named("assetId")
        public var assetId: String
        @Named("assetVersion")
        public var assetVersion: String
        @Named("formatProperties")
        public var formatProperties: [Amazon.Ads.Sponsored.Brands.FormatProperties]?

        public init(assetId: String, assetVersion: String, formatProperties: [Amazon.Ads.Sponsored.Brands.FormatProperties]? = nil) {
            self.assetId = assetId
            self.assetVersion = assetVersion
            self.formatProperties = formatProperties
        }
    }
}
