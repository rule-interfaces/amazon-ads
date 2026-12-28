import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAdGroupBid: Hashable, Sendable, JSON.Coded {
        @Named("defaultBid")
        public var defaultBid: Double?

        public init(defaultBid: Double? = nil) {
            self.defaultBid = defaultBid
        }
    }
}
