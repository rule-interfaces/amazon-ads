import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products.Global {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductCreativeSettings: Hashable, Sendable, JSON.Coded {
        @Named("advertisedProduct")
        public var advertisedProduct: Amazon.Ads.Sponsored.Products.Global.AdvertisedProducts

        public init(advertisedProduct: Amazon.Ads.Sponsored.Products.Global.AdvertisedProducts) {
            self.advertisedProduct = advertisedProduct
        }
    }
}
