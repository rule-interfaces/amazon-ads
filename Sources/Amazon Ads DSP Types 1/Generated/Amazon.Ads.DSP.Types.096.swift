import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAudio: Hashable, Sendable, JSON.Coded {
        @Named("assetId")
        public var assetId: String?
        @Named("assetVersion")
        public var assetVersion: String?

        public init(assetId: String? = nil, assetVersion: String? = nil) {
            self.assetId = assetId
            self.assetVersion = assetVersion
        }
    }
}
