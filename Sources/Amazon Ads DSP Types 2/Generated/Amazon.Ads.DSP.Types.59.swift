public import Amazon_Ads_DSP_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductValue: Hashable, Sendable, JSON.Coded {
        @Named("marketplaceSettings")
        public var marketplaceSettings: [Amazon.Ads.DSP.ProductMarketplaceSetting]?
        @Named("productId")
        public var productId: String?

        public init(marketplaceSettings: [Amazon.Ads.DSP.ProductMarketplaceSetting]? = nil, productId: String? = nil) {
            self.marketplaceSettings = marketplaceSettings
            self.productId = productId
        }
    }
}
