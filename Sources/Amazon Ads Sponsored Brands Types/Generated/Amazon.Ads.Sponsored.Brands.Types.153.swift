import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManualCollectionSettings: Hashable, Sendable, JSON.Coded {
        @Named("landingPage")
        public var landingPage: Amazon.Ads.Sponsored.Brands.CollectionLandingPage
        @Named("productInclusions")
        public var productInclusions: [Amazon.Ads.Sponsored.Brands.AdvertisedProducts]
        @Named("sharedSettings")
        public var sharedSettings: Amazon.Ads.Sponsored.Brands.SharedCollectionSettings
        public var title: String?

        public init(
            landingPage: Amazon.Ads.Sponsored.Brands.CollectionLandingPage,
            productInclusions: [Amazon.Ads.Sponsored.Brands.AdvertisedProducts],
            sharedSettings: Amazon.Ads.Sponsored.Brands.SharedCollectionSettings,
            title: String? = nil
        ) {
            self.landingPage = landingPage
            self.productInclusions = productInclusions
            self.sharedSettings = sharedSettings
            self.title = title
        }
    }
}
