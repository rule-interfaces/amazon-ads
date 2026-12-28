import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateProductCollectionSettings: Hashable, Sendable, JSON.Coded {
        public var brand: String?
        @Named("brandLogos")
        public var brandLogos: [Amazon.Ads.Sponsored.Brands.CreateImage]?
        @Named("creativePropertiesToOptimize")
        public var creativePropertiesToOptimize: [String]?
        @Named("customImages")
        public var customImages: [Amazon.Ads.Sponsored.Brands.CreateImage]?
        @Named("enableCreativeAutoTranslation")
        public var enableCreativeAutoTranslation: Bool?
        public var headlines: [String]?
        @Named("landingPage")
        public var landingPage: Amazon.Ads.Sponsored.Brands.UpdateProductCollectionLandingPage?
        public var products: [Amazon.Ads.Sponsored.Brands.CreateAdvertisedProducts]?

        public init(
            brand: String? = nil,
            brandLogos: [Amazon.Ads.Sponsored.Brands.CreateImage]? = nil,
            creativePropertiesToOptimize: [String]? = nil,
            customImages: [Amazon.Ads.Sponsored.Brands.CreateImage]? = nil,
            enableCreativeAutoTranslation: Bool? = nil,
            headlines: [String]? = nil,
            landingPage: Amazon.Ads.Sponsored.Brands.UpdateProductCollectionLandingPage? = nil,
            products: [Amazon.Ads.Sponsored.Brands.CreateAdvertisedProducts]? = nil
        ) {
            self.brand = brand
            self.brandLogos = brandLogos
            self.creativePropertiesToOptimize = creativePropertiesToOptimize
            self.customImages = customImages
            self.enableCreativeAutoTranslation = enableCreativeAutoTranslation
            self.headlines = headlines
            self.landingPage = landingPage
            self.products = products
        }
    }
}
