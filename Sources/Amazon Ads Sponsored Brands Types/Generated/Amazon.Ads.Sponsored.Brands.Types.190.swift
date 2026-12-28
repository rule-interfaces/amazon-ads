import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CardCreativeElement: Hashable, Sendable, JSON.Coded {
        public var headline: String
        @Named("landingPage")
        public var landingPage: Amazon.Ads.Sponsored.Brands.StoreSpotlightLandingPage
        public var products: Amazon.Ads.Sponsored.Brands.AdvertisedProducts

        public init(headline: String, landingPage: Amazon.Ads.Sponsored.Brands.StoreSpotlightLandingPage, products: Amazon.Ads.Sponsored.Brands.AdvertisedProducts) {
            self.headline = headline
            self.landingPage = landingPage
            self.products = products
        }
    }
}
