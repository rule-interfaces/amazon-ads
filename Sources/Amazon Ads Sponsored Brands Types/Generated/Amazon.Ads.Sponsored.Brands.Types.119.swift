import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateStoreSpotlightSettings: Hashable, Sendable, JSON.Coded {
        public var brand: String?
        @Named("brandLogos")
        public var brandLogos: [Amazon.Ads.Sponsored.Brands.CreateImage]?
        public var cards: [Amazon.Ads.Sponsored.Brands.CreateCardCreativeElement]?
        @Named("creativePropertiesToOptimize")
        public var creativePropertiesToOptimize: [String]?
        @Named("enableCreativeAutoTranslation")
        public var enableCreativeAutoTranslation: Bool?
        public var headlines: [String]?
        @Named("landingPage")
        public var landingPage: Amazon.Ads.Sponsored.Brands.UpdateStoreSpotlightLandingPage?

        public init(
            brand: String? = nil,
            brandLogos: [Amazon.Ads.Sponsored.Brands.CreateImage]? = nil,
            cards: [Amazon.Ads.Sponsored.Brands.CreateCardCreativeElement]? = nil,
            creativePropertiesToOptimize: [String]? = nil,
            enableCreativeAutoTranslation: Bool? = nil,
            headlines: [String]? = nil,
            landingPage: Amazon.Ads.Sponsored.Brands.UpdateStoreSpotlightLandingPage? = nil
        ) {
            self.brand = brand
            self.brandLogos = brandLogos
            self.cards = cards
            self.creativePropertiesToOptimize = creativePropertiesToOptimize
            self.enableCreativeAutoTranslation = enableCreativeAutoTranslation
            self.headlines = headlines
            self.landingPage = landingPage
        }
    }
}
