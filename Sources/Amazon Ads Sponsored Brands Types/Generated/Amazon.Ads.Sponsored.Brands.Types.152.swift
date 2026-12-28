import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrandGallerySettings: Hashable, Sendable, JSON.Coded {
        public var brand: String
        @Named("brandLogos")
        public var brandLogos: [Amazon.Ads.Sponsored.Brands.Image]
        public var cards: [Amazon.Ads.Sponsored.Brands.BrandGalleryCardCreativeElement]
        @Named("customImages")
        public var customImages: [Amazon.Ads.Sponsored.Brands.Image]
        public var headlines: [String]
        @Named("landingPage")
        public var landingPage: Amazon.Ads.Sponsored.Brands.StoreSpotlightLandingPage
        @Named("creativePropertiesToOptimize")
        public var creativePropertiesToOptimize: [String]?
        @Named("enableCreativeAutoTranslation")
        public var enableCreativeAutoTranslation: Bool?
        @Named("moderationStatus")
        public var moderationStatus: Amazon.Ads.Sponsored.Brands.CreativeStatus?
        @Named("untranslatedHeadlines")
        public var untranslatedHeadlines: [String]?

        public init(
            brand: String,
            brandLogos: [Amazon.Ads.Sponsored.Brands.Image],
            cards: [Amazon.Ads.Sponsored.Brands.BrandGalleryCardCreativeElement],
            customImages: [Amazon.Ads.Sponsored.Brands.Image],
            headlines: [String],
            landingPage: Amazon.Ads.Sponsored.Brands.StoreSpotlightLandingPage,
            creativePropertiesToOptimize: [String]? = nil,
            enableCreativeAutoTranslation: Bool? = nil,
            moderationStatus: Amazon.Ads.Sponsored.Brands.CreativeStatus? = nil,
            untranslatedHeadlines: [String]? = nil
        ) {
            self.brand = brand
            self.brandLogos = brandLogos
            self.cards = cards
            self.customImages = customImages
            self.headlines = headlines
            self.landingPage = landingPage
            self.creativePropertiesToOptimize = creativePropertiesToOptimize
            self.enableCreativeAutoTranslation = enableCreativeAutoTranslation
            self.moderationStatus = moderationStatus
            self.untranslatedHeadlines = untranslatedHeadlines
        }
    }
}
