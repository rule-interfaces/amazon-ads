import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateIntegralAdScienceQualitySync: Hashable, Sendable, JSON.Coded {
        @Named("segmentId")
        public var segmentId: String?

        public init(segmentId: String? = nil) {
            self.segmentId = segmentId
        }
    }
}
