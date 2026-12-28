import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateProductVideoSettings: Hashable, Sendable, JSON.Coded {
        public var videos: [Amazon.Ads.Sponsored.Brands.CreateVideo]
        public var brand: String?
        @Named("brandLogos")
        public var brandLogos: [Amazon.Ads.Sponsored.Brands.CreateImage]?
        @Named("enableCreativeAutoTranslation")
        public var enableCreativeAutoTranslation: Bool?
        public var headlines: [String]?
        @Named("landingPage")
        public var landingPage: Amazon.Ads.Sponsored.Brands.CreateVideoLandingPage?
        public var products: [Amazon.Ads.Sponsored.Brands.CreateAdvertisedProducts]?

        public init(
            videos: [Amazon.Ads.Sponsored.Brands.CreateVideo],
            brand: String? = nil,
            brandLogos: [Amazon.Ads.Sponsored.Brands.CreateImage]? = nil,
            enableCreativeAutoTranslation: Bool? = nil,
            headlines: [String]? = nil,
            landingPage: Amazon.Ads.Sponsored.Brands.CreateVideoLandingPage? = nil,
            products: [Amazon.Ads.Sponsored.Brands.CreateAdvertisedProducts]? = nil
        ) {
            self.videos = videos
            self.brand = brand
            self.brandLogos = brandLogos
            self.enableCreativeAutoTranslation = enableCreativeAutoTranslation
            self.headlines = headlines
            self.landingPage = landingPage
            self.products = products
        }
    }
}
