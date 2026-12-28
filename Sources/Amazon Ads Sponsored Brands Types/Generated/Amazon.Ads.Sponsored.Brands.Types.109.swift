import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateManualCollectionSettings: Hashable, Sendable, JSON.Coded {
        @Named("landingPage")
        public var landingPage: Amazon.Ads.Sponsored.Brands.CreateCollectionLandingPage
        @Named("productInclusions")
        public var productInclusions: [Amazon.Ads.Sponsored.Brands.CreateAdvertisedProducts]
        @Named("sharedSettings")
        public var sharedSettings: Amazon.Ads.Sponsored.Brands.CreateSharedCollectionSettings
        public var title: String?

        public init(
            landingPage: Amazon.Ads.Sponsored.Brands.CreateCollectionLandingPage,
            productInclusions: [Amazon.Ads.Sponsored.Brands.CreateAdvertisedProducts],
            sharedSettings: Amazon.Ads.Sponsored.Brands.CreateSharedCollectionSettings,
            title: String? = nil
        ) {
            self.landingPage = landingPage
            self.productInclusions = productInclusions
            self.sharedSettings = sharedSettings
            self.title = title
        }
    }
}
