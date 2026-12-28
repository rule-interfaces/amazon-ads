import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products.Global {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateProductCreative: Hashable, Sendable, JSON.Coded {
        @Named("productCreativeSettings")
        public var productCreativeSettings: Amazon.Ads.Sponsored.Products.Global.CreateProductCreativeSettings

        public init(productCreativeSettings: Amazon.Ads.Sponsored.Products.Global.CreateProductCreativeSettings) {
            self.productCreativeSettings = productCreativeSettings
        }
    }
}
