import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products.Global {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductValue: Hashable, Sendable, JSON.Coded {
        @Named("marketplaceSettings")
        public var marketplaceSettings: [Amazon.Ads.Sponsored.Products.Global.ProductMarketplaceSetting]
        @Named("productId")
        public var productId: String?

        public init(marketplaceSettings: [Amazon.Ads.Sponsored.Products.Global.ProductMarketplaceSetting], productId: String? = nil) {
            self.marketplaceSettings = marketplaceSettings
            self.productId = productId
        }
    }
}
