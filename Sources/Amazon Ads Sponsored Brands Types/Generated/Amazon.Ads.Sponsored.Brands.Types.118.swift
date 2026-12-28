import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateProductVideoSettings: Hashable, Sendable, JSON.Coded {
        public var brand: String?
        @Named("brandLogos")
        public var brandLogos: [Amazon.Ads.Sponsored.Brands.CreateImage]?
        @Named("enableCreativeAutoTranslation")
        public var enableCreativeAutoTranslation: Bool?
        public var headlines: [String]?
        @Named("landingPage")
        public var landingPage: Amazon.Ads.Sponsored.Brands.UpdateVideoLandingPage?
        public var products: [Amazon.Ads.Sponsored.Brands.CreateAdvertisedProducts]?
        public var videos: [Amazon.Ads.Sponsored.Brands.CreateVideo]?

        public init(
            brand: String? = nil,
            brandLogos: [Amazon.Ads.Sponsored.Brands.CreateImage]? = nil,
            enableCreativeAutoTranslation: Bool? = nil,
            headlines: [String]? = nil,
            landingPage: Amazon.Ads.Sponsored.Brands.UpdateVideoLandingPage? = nil,
            products: [Amazon.Ads.Sponsored.Brands.CreateAdvertisedProducts]? = nil,
            videos: [Amazon.Ads.Sponsored.Brands.CreateVideo]? = nil
        ) {
            self.brand = brand
            self.brandLogos = brandLogos
            self.enableCreativeAutoTranslation = enableCreativeAutoTranslation
            self.headlines = headlines
            self.landingPage = landingPage
            self.products = products
            self.videos = videos
        }
    }
}
