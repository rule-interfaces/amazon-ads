import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateProductCreativeSettings: Hashable, Sendable, JSON.Coded {
        @Named("spotlightVideos")
        public var spotlightVideos: Amazon.Ads.Sponsored.Products.UpdateSpotlightVideoSettings?

        public init(spotlightVideos: Amazon.Ads.Sponsored.Products.UpdateSpotlightVideoSettings? = nil) {
            self.spotlightVideos = spotlightVideos
        }
    }
}
