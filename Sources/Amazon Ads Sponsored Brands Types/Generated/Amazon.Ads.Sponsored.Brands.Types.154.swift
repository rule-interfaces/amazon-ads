import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductCollectionSettings: Hashable, Sendable, JSON.Coded {
        public var brand: String
        @Named("brandLogos")
        public var brandLogos: [Amazon.Ads.Sponsored.Brands.Image]
        @Named("customImages")
        public var customImages: [Amazon.Ads.Sponsored.Brands.Image]
        public var headlines: [String]
        @Named("landingPage")
        public var landingPage: Amazon.Ads.Sponsored.Brands.ProductCollectionLandingPage
        @Named("creativePropertiesToOptimize")
        public var creativePropertiesToOptimize: [String]?
        @Named("enableCreativeAutoTranslation")
        public var enableCreativeAutoTranslation: Bool?
        @Named("moderationStatus")
        public var moderationStatus: Amazon.Ads.Sponsored.Brands.CreativeStatus?
        public var products: [Amazon.Ads.Sponsored.Brands.AdvertisedProducts]?
        @Named("untranslatedHeadlines")
        public var untranslatedHeadlines: [String]?

        public init(
            brand: String,
            brandLogos: [Amazon.Ads.Sponsored.Brands.Image],
            customImages: [Amazon.Ads.Sponsored.Brands.Image],
            headlines: [String],
            landingPage: Amazon.Ads.Sponsored.Brands.ProductCollectionLandingPage,
            creativePropertiesToOptimize: [String]? = nil,
            enableCreativeAutoTranslation: Bool? = nil,
            moderationStatus: Amazon.Ads.Sponsored.Brands.CreativeStatus? = nil,
            products: [Amazon.Ads.Sponsored.Brands.AdvertisedProducts]? = nil,
            untranslatedHeadlines: [String]? = nil
        ) {
            self.brand = brand
            self.brandLogos = brandLogos
            self.customImages = customImages
            self.headlines = headlines
            self.landingPage = landingPage
            self.creativePropertiesToOptimize = creativePropertiesToOptimize
            self.enableCreativeAutoTranslation = enableCreativeAutoTranslation
            self.moderationStatus = moderationStatus
            self.products = products
            self.untranslatedHeadlines = untranslatedHeadlines
        }
    }
}
