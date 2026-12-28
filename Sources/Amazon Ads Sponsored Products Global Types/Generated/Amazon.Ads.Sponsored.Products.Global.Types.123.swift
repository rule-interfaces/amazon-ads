import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products.Global {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateProductCategoryRefinementValue: Hashable, Sendable, JSON.Coded {
        @Named("marketplaceSettings")
        public var marketplaceSettings: [Amazon.Ads.Sponsored.Products.Global.CreateProductCategoryRefinementMarketplaceSetting]

        public init(marketplaceSettings: [Amazon.Ads.Sponsored.Products.Global.CreateProductCategoryRefinementMarketplaceSetting]) {
            self.marketplaceSettings = marketplaceSettings
        }
    }
}
