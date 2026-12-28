import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAdGroupBid: Hashable, Sendable, JSON.Coded {
        @Named("baseBid")
        public var baseBid: Double?
        @Named("maxAverageBid")
        public var maxAverageBid: Double?

        public init(baseBid: Double? = nil, maxAverageBid: Double? = nil) {
            self.baseBid = baseBid
            self.maxAverageBid = maxAverageBid
        }
    }
}
