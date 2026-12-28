import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KeywordsPricing: Hashable, Sendable, JSON.Coded {
        public var price: Amazon.Ads.Sponsored.Brands.AdvertisingDealPrice
        @Named("validKeywords")
        public var validKeywords: [String]

        public init(price: Amazon.Ads.Sponsored.Brands.AdvertisingDealPrice, validKeywords: [String]) {
            self.price = price
            self.validKeywords = validKeywords
        }
    }
}
