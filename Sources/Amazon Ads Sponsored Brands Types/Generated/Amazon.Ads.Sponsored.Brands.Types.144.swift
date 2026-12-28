import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateBrandGalleryCardCreativeElement: Hashable, Sendable, JSON.Coded {
        @Named("customImage")
        public var customImage: Amazon.Ads.Sponsored.Brands.CreateImage
        public var headline: String
        @Named("landingPage")
        public var landingPage: Amazon.Ads.Sponsored.Brands.CreateStoreSpotlightLandingPage

        public init(customImage: Amazon.Ads.Sponsored.Brands.CreateImage, headline: String, landingPage: Amazon.Ads.Sponsored.Brands.CreateStoreSpotlightLandingPage) {
            self.customImage = customImage
            self.headline = headline
            self.landingPage = landingPage
        }
    }
}
