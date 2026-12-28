import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductVideoSettings: Hashable, Sendable, JSON.Coded {
        @Named("untranslatedVideos")
        public var untranslatedVideos: [Amazon.Ads.Sponsored.Brands.Video]
        public var videos: [Amazon.Ads.Sponsored.Brands.Video]
        public var brand: String?
        @Named("brandLogos")
        public var brandLogos: [Amazon.Ads.Sponsored.Brands.Image]?
        @Named("enableCreativeAutoTranslation")
        public var enableCreativeAutoTranslation: Bool?
        public var headlines: [String]?
        @Named("landingPage")
        public var landingPage: Amazon.Ads.Sponsored.Brands.VideoLandingPage?
        @Named("moderationStatus")
        public var moderationStatus: Amazon.Ads.Sponsored.Brands.CreativeStatus?
        public var products: [Amazon.Ads.Sponsored.Brands.AdvertisedProducts]?
        @Named("untranslatedHeadlines")
        public var untranslatedHeadlines: [String]?

        public init(
            untranslatedVideos: [Amazon.Ads.Sponsored.Brands.Video],
            videos: [Amazon.Ads.Sponsored.Brands.Video],
            brand: String? = nil,
            brandLogos: [Amazon.Ads.Sponsored.Brands.Image]? = nil,
            enableCreativeAutoTranslation: Bool? = nil,
            headlines: [String]? = nil,
            landingPage: Amazon.Ads.Sponsored.Brands.VideoLandingPage? = nil,
            moderationStatus: Amazon.Ads.Sponsored.Brands.CreativeStatus? = nil,
            products: [Amazon.Ads.Sponsored.Brands.AdvertisedProducts]? = nil,
            untranslatedHeadlines: [String]? = nil
        ) {
            self.untranslatedVideos = untranslatedVideos
            self.videos = videos
            self.brand = brand
            self.brandLogos = brandLogos
            self.enableCreativeAutoTranslation = enableCreativeAutoTranslation
            self.headlines = headlines
            self.landingPage = landingPage
            self.moderationStatus = moderationStatus
            self.products = products
            self.untranslatedHeadlines = untranslatedHeadlines
        }
    }
}
