import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateCardCreativeElement: Hashable, Sendable, JSON.Coded {
        public var headline: String
        @Named("landingPage")
        public var landingPage: Amazon.Ads.Sponsored.Brands.CreateStoreSpotlightLandingPage
        public var products: Amazon.Ads.Sponsored.Brands.CreateAdvertisedProducts

        public init(headline: String, landingPage: Amazon.Ads.Sponsored.Brands.CreateStoreSpotlightLandingPage, products: Amazon.Ads.Sponsored.Brands.CreateAdvertisedProducts) {
            self.headline = headline
            self.landingPage = landingPage
            self.products = products
        }
    }
}
