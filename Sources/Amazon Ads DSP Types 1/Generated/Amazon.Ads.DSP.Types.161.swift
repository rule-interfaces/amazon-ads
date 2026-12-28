import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateDoubleVerifyCustomContextualSegmentId: Hashable, Sendable, JSON.Coded {
        @Named("doubleVerifySegmentId")
        public var doubleVerifySegmentId: String?

        public init(doubleVerifySegmentId: String? = nil) {
            self.doubleVerifySegmentId = doubleVerifySegmentId
        }
    }
}
