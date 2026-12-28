import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateAudio: Hashable, Sendable, JSON.Coded {
        @Named("assetId")
        public var assetId: String
        @Named("assetVersion")
        public var assetVersion: String

        public init(assetId: String, assetVersion: String) {
            self.assetId = assetId
            self.assetVersion = assetVersion
        }
    }
}
