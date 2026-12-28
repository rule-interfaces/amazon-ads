public import Amazon_Ads_DSP_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Image: Hashable, Sendable, JSON.Coded {
        @Named("assetId")
        public var assetId: String
        @Named("assetVersion")
        public var assetVersion: String
        @Named("formatProperties")
        public var formatProperties: [Amazon.Ads.DSP.FormatProperties]?

        public init(assetId: String, assetVersion: String, formatProperties: [Amazon.Ads.DSP.FormatProperties]? = nil) {
            self.assetId = assetId
            self.assetVersion = assetVersion
            self.formatProperties = formatProperties
        }
    }
}
