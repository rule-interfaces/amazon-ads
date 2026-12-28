import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products.Global {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdGroupBid: Hashable, Sendable, JSON.Coded {
        @Named("marketplaceSettings")
        public var marketplaceSettings: [Amazon.Ads.Sponsored.Products.Global.AdGroupBidMarketplaceSetting]?

        public init(marketplaceSettings: [Amazon.Ads.Sponsored.Products.Global.AdGroupBidMarketplaceSetting]? = nil) {
            self.marketplaceSettings = marketplaceSettings
        }
    }
}
