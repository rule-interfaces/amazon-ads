import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateProductCollectionSettings: Hashable, Sendable, JSON.Coded {
        public var brand: String
        @Named("brandLogos")
        public var brandLogos: [Amazon.Ads.Sponsored.Brands.CreateImage]
        @Named("customImages")
        public var customImages: [Amazon.Ads.Sponsored.Brands.CreateImage]
        public var headlines: [String]
        @Named("landingPage")
        public var landingPage: Amazon.Ads.Sponsored.Brands.CreateProductCollectionLandingPage
        @Named("creativePropertiesToOptimize")
        public var creativePropertiesToOptimize: [String]?
        @Named("enableCreativeAutoTranslation")
        public var enableCreativeAutoTranslation: Bool?
        public var products: [Amazon.Ads.Sponsored.Brands.CreateAdvertisedProducts]?

        public init(
            brand: String,
            brandLogos: [Amazon.Ads.Sponsored.Brands.CreateImage],
            customImages: [Amazon.Ads.Sponsored.Brands.CreateImage],
            headlines: [String],
            landingPage: Amazon.Ads.Sponsored.Brands.CreateProductCollectionLandingPage,
            creativePropertiesToOptimize: [String]? = nil,
            enableCreativeAutoTranslation: Bool? = nil,
            products: [Amazon.Ads.Sponsored.Brands.CreateAdvertisedProducts]? = nil
        ) {
            self.brand = brand
            self.brandLogos = brandLogos
            self.customImages = customImages
            self.headlines = headlines
            self.landingPage = landingPage
            self.creativePropertiesToOptimize = creativePropertiesToOptimize
            self.enableCreativeAutoTranslation = enableCreativeAutoTranslation
            self.products = products
        }
    }
}
