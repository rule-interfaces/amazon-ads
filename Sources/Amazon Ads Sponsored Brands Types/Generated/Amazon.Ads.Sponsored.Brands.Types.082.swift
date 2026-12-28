import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateAdvertisingDealPrice: Hashable, Sendable, JSON.Coded {
        @Named("priceType")
        public let priceType: Amazon.Ads.Sponsored.Brands.CreateAdvertisingDealPrice.PriceType
        public var value: Double

        public init(value: Double) {
            self.value = value
            self.priceType = .fixedPrice
        }

        private init(priceType: Amazon.Ads.Sponsored.Brands.CreateAdvertisingDealPrice.PriceType, value: Double) {
            self.priceType = priceType
            self.value = value
        }
    }
}

extension Amazon.Ads.Sponsored.Brands.CreateAdvertisingDealPrice.PriceType {
    public var description: String { rawValue }
}

extension Amazon.Ads.Sponsored.Brands.CreateAdvertisingDealPrice {
    public enum PriceType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fixedPrice = "FIXED_PRICE"
    }
}
