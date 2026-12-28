public import Amazon_Ads_DSP_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateImage: Hashable, Sendable, JSON.Coded {
        @Named("assetId")
        public var assetId: String?
        @Named("assetVersion")
        public var assetVersion: String?
        @Named("formatProperties")
        public var formatProperties: [Amazon.Ads.DSP.CreateFormatProperties]?

        public init(assetId: String? = nil, assetVersion: String? = nil, formatProperties: [Amazon.Ads.DSP.CreateFormatProperties]? = nil) {
            self.assetId = assetId
            self.assetVersion = assetVersion
            self.formatProperties = formatProperties
        }
    }
}
