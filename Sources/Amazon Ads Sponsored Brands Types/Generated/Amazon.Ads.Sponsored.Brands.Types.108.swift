import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateBrandGallerySettings: Hashable, Sendable, JSON.Coded {
        public var brand: String
        @Named("brandLogos")
        public var brandLogos: [Amazon.Ads.Sponsored.Brands.CreateImage]
        public var cards: [Amazon.Ads.Sponsored.Brands.CreateBrandGalleryCardCreativeElement]
        @Named("customImages")
        public var customImages: [Amazon.Ads.Sponsored.Brands.CreateImage]
        public var headlines: [String]
        @Named("landingPage")
        public var landingPage: Amazon.Ads.Sponsored.Brands.CreateStoreSpotlightLandingPage
        @Named("creativePropertiesToOptimize")
        public var creativePropertiesToOptimize: [String]?
        @Named("enableCreativeAutoTranslation")
        public var enableCreativeAutoTranslation: Bool?

        public init(
            brand: String,
            brandLogos: [Amazon.Ads.Sponsored.Brands.CreateImage],
            cards: [Amazon.Ads.Sponsored.Brands.CreateBrandGalleryCardCreativeElement],
            customImages: [Amazon.Ads.Sponsored.Brands.CreateImage],
            headlines: [String],
            landingPage: Amazon.Ads.Sponsored.Brands.CreateStoreSpotlightLandingPage,
            creativePropertiesToOptimize: [String]? = nil,
            enableCreativeAutoTranslation: Bool? = nil
        ) {
            self.brand = brand
            self.brandLogos = brandLogos
            self.cards = cards
            self.customImages = customImages
            self.headlines = headlines
            self.landingPage = landingPage
            self.creativePropertiesToOptimize = creativePropertiesToOptimize
            self.enableCreativeAutoTranslation = enableCreativeAutoTranslation
        }
    }
}
