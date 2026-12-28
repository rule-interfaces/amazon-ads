import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products.Global {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateProductCreativeSettings: Hashable, Sendable, JSON.Coded {
        @Named("advertisedProduct")
        public var advertisedProduct: Amazon.Ads.Sponsored.Products.Global.CreateAdvertisedProducts

        public init(advertisedProduct: Amazon.Ads.Sponsored.Products.Global.CreateAdvertisedProducts) {
            self.advertisedProduct = advertisedProduct
        }
    }
}
