import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAdvertisingDealPrice: Hashable, Sendable, JSON.Coded {
        @Named("priceType")
        public var priceType: String?
        public var value: Double?

        public init(priceType: String? = nil, value: Double? = nil) {
            self.priceType = priceType
            self.value = value
        }
    }
}
