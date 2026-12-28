import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateManualCollectionSettings: Hashable, Sendable, JSON.Coded {
        @Named("landingPage")
        public var landingPage: Amazon.Ads.Sponsored.Brands.UpdateCollectionLandingPage?
        @Named("productInclusions")
        public var productInclusions: [Amazon.Ads.Sponsored.Brands.CreateAdvertisedProducts]?
        @Named("sharedSettings")
        public var sharedSettings: Amazon.Ads.Sponsored.Brands.UpdateSharedCollectionSettings?
        public var title: String?

        public init(
            landingPage: Amazon.Ads.Sponsored.Brands.UpdateCollectionLandingPage? = nil,
            productInclusions: [Amazon.Ads.Sponsored.Brands.CreateAdvertisedProducts]? = nil,
            sharedSettings: Amazon.Ads.Sponsored.Brands.UpdateSharedCollectionSettings? = nil,
            title: String? = nil
        ) {
            self.landingPage = landingPage
            self.productInclusions = productInclusions
            self.sharedSettings = sharedSettings
            self.title = title
        }
    }
}
