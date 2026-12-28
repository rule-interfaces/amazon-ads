import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products.Global {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductCategoryRefinementValue: Hashable, Sendable, JSON.Coded {
        @Named("marketplaceSettings")
        public var marketplaceSettings: [Amazon.Ads.Sponsored.Products.Global.ProductCategoryRefinementMarketplaceSetting]

        public init(marketplaceSettings: [Amazon.Ads.Sponsored.Products.Global.ProductCategoryRefinementMarketplaceSetting]) {
            self.marketplaceSettings = marketplaceSettings
        }
    }
}
