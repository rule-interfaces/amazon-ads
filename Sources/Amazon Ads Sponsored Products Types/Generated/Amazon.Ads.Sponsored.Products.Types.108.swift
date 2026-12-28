import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductCreativeSettings: Hashable, Sendable, JSON.Coded {
        @Named("advertisedProduct")
        public var advertisedProduct: Amazon.Ads.Sponsored.Products.AdvertisedProducts
        public var headline: String?
        @Named("spotlightVideos")
        public var spotlightVideos: Amazon.Ads.Sponsored.Products.SpotlightVideoSettings?

        public init(advertisedProduct: Amazon.Ads.Sponsored.Products.AdvertisedProducts, headline: String? = nil, spotlightVideos: Amazon.Ads.Sponsored.Products.SpotlightVideoSettings? = nil) {
            self.advertisedProduct = advertisedProduct
            self.headline = headline
            self.spotlightVideos = spotlightVideos
        }
    }
}
