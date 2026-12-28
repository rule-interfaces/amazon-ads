import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductCreative: Hashable, Sendable, JSON.Coded {
        @Named("productCreativeSettings")
        public var productCreativeSettings: Amazon.Ads.Sponsored.Products.ProductCreativeSettings

        public init(productCreativeSettings: Amazon.Ads.Sponsored.Products.ProductCreativeSettings) {
            self.productCreativeSettings = productCreativeSettings
        }
    }
}
