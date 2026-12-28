public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateTargetBid: Hashable, Sendable, JSON.Coded {
        public var bid: Double?

        public init(bid: Double? = nil) {
            self.bid = bid
        }
    }
}
