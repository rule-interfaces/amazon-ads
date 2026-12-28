import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateProductCreativeSettings: Hashable, Sendable, JSON.Coded {
        @Named("advertisedProduct")
        public var advertisedProduct: Amazon.Ads.Sponsored.Products.CreateAdvertisedProducts
        public var headline: String?
        @Named("spotlightVideos")
        public var spotlightVideos: Amazon.Ads.Sponsored.Products.CreateSpotlightVideoSettings?

        public init(
            advertisedProduct: Amazon.Ads.Sponsored.Products.CreateAdvertisedProducts,
            headline: String? = nil,
            spotlightVideos: Amazon.Ads.Sponsored.Products.CreateSpotlightVideoSettings? = nil
        ) {
            self.advertisedProduct = advertisedProduct
            self.headline = headline
            self.spotlightVideos = spotlightVideos
        }
    }
}
